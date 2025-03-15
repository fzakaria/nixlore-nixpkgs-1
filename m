From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Sat, 15 Mar 2025 21:27:15 +0000
Message-ID: <385329.rc1997335744@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1995543581@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1995543581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1997335744
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  patches = [
> +    # Without this patch, the build fails to find `GOOGLE_PROTOBUF_VERIFY_VERSION`
> +    ./add-missing-include.patch
> +  ];
> +
> +  sourceRoot = "${finalAttrs.src.name}/OrthancServer";
> +
> +  nativeBuildInputs = [

Thanks, I fixed it.
