From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 17 Jun 2025 18:55:59 +0000
Message-ID: <412029.rc2152964774@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2152964774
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

Hello. It is the future. There should be an option to choose which version of KDL to output.

There are exactly two versions, KDL v1.0.0 and KDL v2.0.0. It would be nice if we could make this *explicitly specified* and *required* before this format is merged.
