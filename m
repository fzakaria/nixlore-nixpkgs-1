From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronutils: init at 1.10
Date: Wed, 31 Jan 2024 17:18:49 +0000
Message-ID: <279001.rc1473183964@nixpkgs.nixlore.dev>
In-Reply-To: <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
References: <279001@nixpkgs.nixlore.dev> <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279001#discussion_r1473183964
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronutils/package.nix b/pkgs/by-name/cr/cronutils/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  CFLAGS = lib.optional stdenv.isDarwin "-D_DARWIN_C_SOURCE";
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/google/cronutils/releases/tag/version%2F${version}";
> +    description = "Utilities to assist running periodic batch processing jobs";
> +    homepage = "https://github.com/google/cronutils";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ katexochen ];

Is there a `meta.mainProgram` to add here?
