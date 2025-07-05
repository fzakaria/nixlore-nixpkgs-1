From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 05 Jul 2025 07:41:16 +0000
Message-ID: <412029.rc2186918569@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2186918569
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -364,6 +364,67 @@ have a predefined type and string generator already declared under
>      and returning a set with [CDN](https://github.com/dzikoysk/cdn)-specific
>      attributes `type` and `generate` as specified [below](#pkgs-formats-result).
>  
> +`pkgs.formats.kdl` { `version` }
> +
> +:   A function taking a version number (which must be exactly `1`, for future extensibility)

ooh! `jsonkdl` supports KDL version 1 *and* 2. this doc is now outdated! :D

```suggestion
:   A function taking a KDL version (`version == 1 || version == 2`)
```
