From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 16:01:22 +0000
Message-ID: <392837.rc2020190717@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2020127814@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2020127814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020190717
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -10,6 +10,8 @@
>    Users on old macOS versions should consider upgrading to a supported version (potentially using [OpenCore Legacy Patcher](https://dortania.github.io/OpenCore-Legacy-Patcher/) for old hardware) or installing NixOS.
>    If neither of those options are viable and you require new versions of software, [MacPorts](https://www.macports.org/) supports versions back to Mac OS X Snow Leopard 10.6.
>  
> +- Initial support for the [COSMIC DE](https://system76.com/cosmic), a Rust-based desktop environment by System76, makers of Pop!_OS. Toggle the greeter (login manager) using `services.displayManager.cosmic-greeter.enable` and the DE itself with `services.desktopManager.cosmic.enable`. Mostly stable but still experimental.

> Up to you, but I think you are tracking development there.

True, but as I said earlier, so far, we are only packaging the cosmic packages. We don't _really_ know how good/bad it performs. We also don't know if a given problem has something to do with our packaging or an issue in upstream itself. So, for now, I think that cosmic tracking issue that Niko mentioned should suffice as a catch-all.
