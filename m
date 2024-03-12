From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Murmur doesn't write the registerPassword to its config file
Date: Tue, 12 Mar 2024 01:06:25 +0000
Message-ID: <294479.c1989722019@nixpkgs.nixlore.dev>
In-Reply-To: <294479@nixpkgs.nixlore.dev>
References: <294479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294479#issuecomment-1989722019
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> It may be a problem with [this file](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/networking/murmur.nix) at line 36 where it has a double equals instead of a exclamation mark equals like the other parameters in that code block, although I'm not really sure.

Oof that's exactly right.

It seems to have been [caused](https://github.com/NixOS/nixpkgs/commit/f3719756b550113c1acbbab00c89a56fb77256f2#diff-5ddcb1cdf743de31a674347091c5c42fc5ba5b8701cbd7c98942896be62c5b44L36) by https://github.com/NixOS/nixpkgs/pull/239624 by @Stunkymonkey
