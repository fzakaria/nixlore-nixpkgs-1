From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Mon, 12 May 2025 18:51:12 +0000
Message-ID: <404991.rc2085265313@nixpkgs.nixlore.dev>
In-Reply-To: <404991.rc2085264496@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.rc2085264496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2085265313
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -42,5 +42,6 @@ buildGoModule (finalAttrs: {
>      description = "The temporal cloud cli.";
>      homepage = "https://www.github.com/temporalio/tcld";
>      license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jkachmar ];

example:

https://github.com/nixos/nixpkgs/blob/05580f4b4433fda48fff30f60dfd303d6ee05d21/pkgs/test/haskell/incremental/default.nix#L36-L38
