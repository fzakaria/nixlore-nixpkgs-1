From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastapi-cli: init at 0.0.4
Date: Wed, 03 Jul 2024 11:13:28 +0000
Message-ID: <324284.rc1664021276@nixpkgs.nixlore.dev>
In-Reply-To: <324284.rc1664011790@nixpkgs.nixlore.dev>
References: <324284@nixpkgs.nixlore.dev> <324284.rc1664011790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324284#discussion_r1664021276
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-cli/package.nix b/pkgs/by-name/fa/fastapi-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "Run and manage FastAPI apps from the command line with FastAPI CLI";
> +    homepage = "https://github.com/tiangolo/fastapi-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ drupol ];
> +    mainProgram = "fastapi-cli";
> +  };

No need, it is already set by the builder.
