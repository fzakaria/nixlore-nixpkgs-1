From: "0nyr" <0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Wed, 21 May 2025 13:00:22 +0000
Message-ID: <401891.c2897886316@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2897886316
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want an example with the fix, with `i3` and `i3lock-color`, here is my config:

[fixed i3 nix derivation | GitHub](https://github.com/0nyr/nixos-config/blob/main/modules/gui/i3.nix)
[i3lock-color lock shell script | GitHub](https://github.com/0nyr/dotfiles/blob/main/i3lock-color/i3lock-color.sh)
