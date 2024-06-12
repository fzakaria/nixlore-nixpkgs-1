From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jansson: adopt; modernize; add more checks
Date: Wed, 12 Jun 2024 06:14:07 +0000
Message-ID: <319221.rc1635869310@nixpkgs.nixlore.dev>
In-Reply-To: <319221.rc1635855293@nixpkgs.nixlore.dev>
References: <319221@nixpkgs.nixlore.dev> <319221.rc1635855293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319221#discussion_r1635869310
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "C library for encoding, decoding and manipulating JSON data";
> +    homepage = "https://github.com/akheron/jansson";
> +    changelog = "https://github.com/akheron/jansson/raw/v${finalAttrs.src.rev}/CHANGES";

you're right! thanks for catching this :)
