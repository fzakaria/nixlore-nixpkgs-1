From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docs: remove docbook support machinery
Date: Thu, 28 Mar 2024 15:33:28 +0000
Message-ID: <296384.rc1543180986@nixpkgs.nixlore.dev>
In-Reply-To: <296384.patch.02aff756c3d4@nixpkgs.nixlore.dev>
References: <296384@nixpkgs.nixlore.dev> <296384.patch.02aff756c3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296384#discussion_r1543180986
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -156,20 +156,4 @@ in rec {
>        echo "file json $dst/options.json" >> $out/nix-support/hydra-build-products
>        echo "file json-br $dst/options.json.br" >> $out/nix-support/hydra-build-products
>      '';
> -
> -  optionsDocBook = lib.warn "optionsDocBook is deprecated since 23.11 and will be removed in 24.05"

We should have a `throw` for another release here.
