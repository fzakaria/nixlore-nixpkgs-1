From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd-boot` doesn't understand option `reboot-for-bitlocker`.
Date: Sun, 01 Sep 2024 09:16:23 +0000
Message-ID: <337038.c2323248637@nixpkgs.nixlore.dev>
In-Reply-To: <337038@nixpkgs.nixlore.dev>
References: <337038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337038#issuecomment-2323248637
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on here. I see `reboot-for-bitlocker`  in `man loader.conf`, but `systemd-boot` simply doesn't recognise the option.

The version of `systemd` in NixOS 24.05 and unstable should have the option too.

Should I ask on the `systemd` bug tracker? LMK.
