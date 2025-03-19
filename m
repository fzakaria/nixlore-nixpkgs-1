From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mani: refactor and add self as maintainer
Date: Wed, 19 Mar 2025 13:38:12 +0000
Message-ID: <391266.rc2003353091@nixpkgs.nixlore.dev>
In-Reply-To: <391266.patch.759aed67039d@nixpkgs.nixlore.dev>
References: <391266@nixpkgs.nixlore.dev> <391266.patch.759aed67039d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391266#discussion_r2003353091
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
> @@ -1,9 +1,9 @@
>  {
> +  lib,
> +  git,

Using `gitMinimal` is perhaps a better option here?
