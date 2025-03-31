From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Mon, 31 Mar 2025 17:37:06 +0000
Message-ID: <394957.rc2021453909@nixpkgs.nixlore.dev>
In-Reply-To: <394957.rc2021443018@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev> <394957.rc2021443018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#discussion_r2021453909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -219,18 +140,15 @@ lib.makeExtensible (
> [...]
> -            hash = "sha256-jBz2Ub65eFYG+aWgSI3AJYvLSghio77fWQiIW1svA9U=";
> -            patches = [
> -              patch-monitorfdhup
> -            ];
> -            self_attribute_name = "nix_2_3";
> -            maintainers = with lib.maintainers; [ flokli ];
> -          }).override
> -          { boehmgc = boehmgc-nix_2_3; }

It is still in place, but implicitly from the `nixDependencies` scope.
