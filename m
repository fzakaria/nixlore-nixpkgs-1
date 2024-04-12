From: "relaxshon" <relaxshon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN 2024.1 unstable is broken
Date: Fri, 12 Apr 2024 17:52:00 +0000
Message-ID: <303582.c2052213450@nixpkgs.nixlore.dev>
In-Reply-To: <303582@nixpkgs.nixlore.dev>
References: <303582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303582#issuecomment-2052213450
X-GitHub-Login: relaxshon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so today i reinstalled my whole system and now everything work fine very strange... it seem the issue was not coming from the hardened kernel (i tested with other kernel). I don't understand where this issue was coming from.. 


> Can you add the output of `nix-shell -p nix-info --run "nix-info -m"`?

Sorry, i didn't check the comment of my issue.. my bad guys  i just reinstalled my system and now it's working


> I had this happening on my machine with the vanilla kernel. After updating to the latest NixOS Unstable, the issue appears to have been resolved.

Thanks i thought i was the only one with this issue but the question is what happened ? why mullvad was broken like that ?
