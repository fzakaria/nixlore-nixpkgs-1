From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: init at 2.10.2
Date: Sun, 13 Apr 2025 14:47:15 +0000
Message-ID: <396703.rc2041140413@nixpkgs.nixlore.dev>
In-Reply-To: <396703.patch.ed93f10d883f@nixpkgs.nixlore.dev>
References: <396703@nixpkgs.nixlore.dev> <396703.patch.ed93f10d883f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396703#discussion_r2041140413
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +  nativeBuildInputs =
> +    [
> +      perl
> +      cmake
> +      ninja
> +      gfortran
> +      pkg-config
> +      nlohmann_json

`nlohmann_json` should be `buildInputs`?
