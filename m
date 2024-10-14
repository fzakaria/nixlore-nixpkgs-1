From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Mon, 14 Oct 2024 00:03:48 +0000
Message-ID: <333806.c2409406145@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2409406145
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for your time and tinker on this issue. 

> In my situation, the mouse reset issue was resolved by enabling rawMouseEnable in-game.

Mouse reset -  I believe Its unrelated to nix, its just a wow thing

The difference between bug i described and reset:
1) `mouse-look mode bug` - after releasing mouse - the in-game cursor is displayed in a **_new position - exactly where we moved the mouse_**  (i am 100% sure in the word "exactly" - i tested it with the help of an in-game addon called cursortrail)
2) `flickering` - after releasing mouse -  in-game cursor appears under **_completely random position_** (or maybe according to your reddit link - its resetting to the middle of the screen, and it just seems like a crazy flick of the in-game camera)

Yes for me - enabling rawMouseEnable also solves this `flickering` indeed. I believe its much more known bug in wow - i remember one time i got it even on windows (maybe).

But for mouse-look mode - personally, i experienced it only on nixos and i think that i tried every related /console command i could find on the internet - nothing helped to me with solving this.
