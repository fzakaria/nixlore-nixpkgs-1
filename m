From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Wed, 18 Jun 2025 08:59:24 +0000
Message-ID: <412029.rc2154058014@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2154058014
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -364,6 +364,67 @@ have a predefined type and string generator already declared under
>      and returning a set with [CDN](https://github.com/dzikoysk/cdn)-specific
>      attributes `type` and `generate` as specified [below](#pkgs-formats-result).
>  
> +`pkgs.formats.kdl` { }
> +
> +:   A function taking an empty attribute set (for future extensibility)

you added the version like i asked, but forgot to update this part of the manual

```suggestion
`pkgs.formats.kdl` { `version` }

:   A function taking a version number (which must be exactly `1`, for future extensibility)
```
