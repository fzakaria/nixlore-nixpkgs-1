From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket-bin: init at 8.16, maintainers: add dpk
Date: Sat, 22 Mar 2025 14:51:03 +0000
Message-ID: <386715.rc2008789554@nixpkgs.nixlore.dev>
In-Reply-To: <386715.patch.8072d495599b@nixpkgs.nixlore.dev>
References: <386715@nixpkgs.nixlore.dev> <386715.patch.8072d495599b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386715#discussion_r2008789554
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/bin.nix b/pkgs/development/interpreters/racket/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +    */
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ dpk ];
> +    mainProgram = "racket";
> +    platforms = lib.platforms.darwin;

Why no Linux version ?
