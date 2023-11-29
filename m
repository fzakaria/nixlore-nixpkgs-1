From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pulseaudio module
Date: Wed, 29 Nov 2023 22:36:48 +0000
Message-ID: <270677.rc1409945626@nixpkgs.nixlore.dev>
In-Reply-To: <270677.patch.d14a788127e6@nixpkgs.nixlore.dev>
References: <270677@nixpkgs.nixlore.dev> <270677.patch.d14a788127e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270677#discussion_r1409945626
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -29,3 +29,6 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - Programs written in [Nim](https://nim-lang.org/) are built with libraries selected by lockfiles.
>    The `nimPackages` and `nim2Packages` sets have been removed.
>    See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
> +
> +- Add `homeMode` option to `hardware.pulseaudio` module to set permission of pulse user home directory to 755 when running in "systemWide" mode;
> +  Fixes [Issue#114399](https://github.com/NixOS/nixpkgs/issues/114399).

```suggestion
- The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
```
