From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clevis: 20 -> 21
Date: Sun, 27 Oct 2024 09:23:28 +0000
Message-ID: <351598.rc1818020606@nixpkgs.nixlore.dev>
In-Reply-To: <351598.patch.965d43f2041c@nixpkgs.nixlore.dev>
References: <351598@nixpkgs.nixlore.dev> <351598.patch.965d43f2041c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351598#discussion_r1818020606
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # corners of cross-compilation in Nixpkgs...
>    strictDeps = false;
>  
> -  # Since 2018-07-11, upstream relies on a hardcoded /bin/cat. See:
> +  # Since 2118-07-11, upstream relies on a hardcoded /bin/cat. See:

@ryantm
