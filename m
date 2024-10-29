From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alexandria: init at 0.12
Date: Tue, 29 Oct 2024 07:21:18 +0000
Message-ID: <345926.rc1820223757@nixpkgs.nixlore.dev>
In-Reply-To: <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
References: <345926@nixpkgs.nixlore.dev> <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345926#discussion_r1820223757
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    hash = "sha256-/RGaZMCJftjzvFLp8J/d9+MsxQwe7P0WfISz0JE3fn4=";
> +  };
> +
> +  cargoHash = "sha256-W8HCpGuDkq8XfdrSvYfAHyX+oh30/bX29qdclN4P5yo=";
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +    LIBCLANG_PATH = "${lib.getLib libclang}/lib";

`rustPlatform.bindgenHook`, again?
