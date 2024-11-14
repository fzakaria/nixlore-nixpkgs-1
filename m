From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] descent3: init at 1.5.0-beta-unstable-2024-10-29
Date: Thu, 14 Nov 2024 12:07:25 +0000
Message-ID: <355710.c2476182922@nixpkgs.nixlore.dev>
In-Reply-To: <355710@nixpkgs.nixlore.dev>
References: <355710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355710#issuecomment-2476182922
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a new version that marks Darwin as a bad platform for `descent3-unwrapped`. I’m sure that you could update the derivation in order to get it to work properly on Darwin, but I don’t have any Darwin systems to test it on.

EDIT: It looks like I messed up the `badPlatforms` list. I pushed another new version that (hopefully) fixes the `badPlatforms` list.

---

@keenanweaver

> I extracted the game files from the GOG installer, CD'd to the directory and ran the binary. Didn't need to do anything else in the longDescription.

This comment helped me realize that I could simplify the instructions in the `longDescription`. I just pushed a new version with simpler instructions. Thank you!
