From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Sat, 05 Oct 2024 02:12:49 +0000
Message-ID: <346059.rc1788464393@nixpkgs.nixlore.dev>
In-Reply-To: <346059.rc1788431413@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.rc1788431413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1788464393
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -7,51 +7,51 @@
>  - **This will be the last release of Nixpkgs to support macOS Sierra 10.12 to macOS Catalina 10.15.**
>    Starting with release 25.05, the minimum supported version will be macOS Big Sur 11, and we cannot guarantee that packages will continue to work on older versions of macOS.
>    Users on old macOS versions should consider upgrading to a supported version (potentially using [OpenCore Legacy Patcher](https://dortania.github.io/OpenCore-Legacy-Patcher/) for old hardware) or installing NixOS.
> -  If neither of those options are viable and you require new versions of software, [MacPorts](https://www.macports.org/) supports back to Mac OS X Snow Leopard 10.6.
> +  If neither of those options are viable and you require new versions of software, [MacPorts](https://www.macports.org/) supports versions back to Mac OS X 10.6 Snow Leopard.

OS X to my knowledge has always followed this sort of version scheming (see the [wikipedia article](https://en.wikipedia.org/wiki/Mac_OS_X_Snow_Leopard) for example), so I figured it would be better to stay consistent with that. Not really sure how to refer to macOS releases though, since yeah like you said it's inconsistent; it's probably best to just leave those
