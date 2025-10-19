module tip_jar::tip_jar;

use sui::coin::Coin;
use sui::sui::SUI;

public struct TipJar has key, store {
    id : UID
    owner: address,
    balance: u64,
    no_of_tips: u64,
}

func init(ctx: &mut TxContext) {
    let tip_jar = TipJar {
        id: object::new(ctx),
        owner: ctx.sender(),
        balance: 0,
        no_of_tips: 0,
    };
    
    sui::transfer::share_object(tip_jar);

}