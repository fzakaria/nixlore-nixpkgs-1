From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.10.0 -> 2.10.1; fix #265883
Date: Wed, 08 Nov 2023 16:07:40 +0000
Message-ID: <266016.rc1386869543@nixpkgs.nixlore.dev>
In-Reply-To: <266016.rc1386857004@nixpkgs.nixlore.dev>
References: <266016@nixpkgs.nixlore.dev> <266016.rc1386857004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266016#discussion_r1386869543
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -31,15 +32,25 @@ in
> [...]
>  
> +  patches = [
> +    # https://github.com/NixOS/nixpkgs/issues/265883
> +    # https://github.com/pdm-project/pdm/pull/2379
> +    (fetchpatch {
> +      name = "fix-template-permission.patch";
> +      url = "https://github.com/pdm-project/pdm/commit/f0efdcefe589bc58c28ccf6ce2d23cad9a81dccc.patch";
> +      hash = "";

I seem to be a little tired. Thanks.
