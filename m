From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Sun, 09 Mar 2025 18:40:49 +0000
Message-ID: <295211.rc1986390857@nixpkgs.nixlore.dev>
In-Reply-To: <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev> <295211.patch.f85d6515fe25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#discussion_r1986390857
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -364,6 +364,67 @@ have a predefined type and string generator already declared under
> [...]
> +`pkgs.formats.kdl` { }
> +
> +:   A function taking an empty attribute set (for future extensibility)
> +    and returning a set with [KDL](https://kdl.dev/)-specific attributes `type`,
> +    `lib` and `generate` as specified [below](#pkgs-formats-result).
> +
> +    `lib` is a set containing the functions `node` and `typed`, which are helper
> +    functions indended to facilitate generating the required structure for pkgs.formats.kdl

```suggestion
    functions intended to facilitate generating the required structure for pkgs.formats.kdl
```
