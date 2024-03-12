From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-snapshotter: init at 0.2.0
Date: Tue, 12 Mar 2024 22:09:42 +0000
Message-ID: <289682.rc1522176243@nixpkgs.nixlore.dev>
In-Reply-To: <289682.patch.f3ea5cfa6ec0@nixpkgs.nixlore.dev>
References: <289682@nixpkgs.nixlore.dev> <289682.patch.f3ea5cfa6ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289682#discussion_r1522176243
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-snapshotter/package.nix b/pkgs/by-name/ni/nix-snapshotter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +in buildGoModule {
> +  pname = "nix-snapshotter";
> +  inherit version src;
> +  vendorHash = "sha256-QBLePOnfsr6I19ddyZNSFDih6mCaZ/NV2Qz1B1pSHxs=";
> +  passthru = { inherit (nix-snapshotter-lib) buildImage; };
> +
> +  meta = {

should mainProgam be set ?
