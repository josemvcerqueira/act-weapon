module act_weapon::act_weapon;

use std::string::String;
use sui::{display, package};

// === Structs ===

public struct ACT_WEAPON() has drop;

public struct Minter has key, store {
    id: UID,
}

public struct Weapon has key, store {
    id: UID,
    name: String,
    edition: String,
    wear_rating: u64,
    rarity: String,
    colourway: String,
    manufacturer: String,
    slot: String,
    creator: String,
    description: String,
    image_url: String,
}

// === Initializer ===

fun init(otw: ACT_WEAPON, ctx: &mut TxContext) {
    let minter = Minter {
        id: object::new(ctx),
    };

    let sender = ctx.sender();

    let publisher = package::claim(otw, ctx);

    let display = display::new<Weapon>(&publisher, ctx);

    transfer::public_transfer(minter, sender);
    transfer::public_transfer(publisher, sender);
    transfer::public_transfer(display, sender);
}

// === Minter Function ===

public fun mint(
    _: &Minter,
    name: String,
    edition: String,
    wear_rating: u64,
    rarity: String,
    colourway: String,
    manufacturer: String,
    slot: String,
    creator: String,
    description: String,
    image_url: String,
    ctx: &mut TxContext,
): Weapon {
    Weapon {
        id: object::new(ctx),
        name,
        edition,
        wear_rating,
        rarity,
        colourway,
        manufacturer,
        slot,
        creator,
        description,
        image_url,
    }
}
