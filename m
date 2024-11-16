From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Sat, 16 Nov 2024 15:42:20 +0000
Message-ID: <355950.c2480622863@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2480622863
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there is some missing context here that's causing the issue

But let's try this first:

1. Remove Discord entry from your nix config
2. Rebuild
3. Restart
4. Collect Garbage *(both WITH and WITHOUT SUDO)*
5. Add Discord again and rebuild again

Then, when you start Discord again from system settings, if ***Discord*** asks you to update, ***DO NOT*** and cancel the prompt for a password. Discord will force you to wait 10 seconds, and after that, it will restart itself and let you use it. At this point, you can shut down Discord and just start Discord from the terminal to trigger the Python script. Then you can again shut down Discord from terminal window and start it normally.
