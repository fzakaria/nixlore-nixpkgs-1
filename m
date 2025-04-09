From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 06:42:43 +0000
Message-ID: <397290.rc2034574742@nixpkgs.nixlore.dev>
In-Reply-To: <397290.r2752239078@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev> <397290.r2752239078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#discussion_r2034574742
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -15,6 +16,15 @@
>    dirty-equals,
>  }:
>  
> +# Sorts RECORD file in wheel archives to make them deterministic

perhaps include a link to https://github.com/NixOS/nixpkgs/issues/384708
