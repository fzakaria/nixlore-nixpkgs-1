From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Tue, 14 Jul 2026 12:29:20 +0000
Message-ID: <378389.rc3578939159@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc3567044249@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc3567044249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3578939159
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = {
> +    description = "Declarative logic programming language for data manipulation";
> +    homepage = "https://logica.dev/";
> +    license = [ lib.licenses.asl20 ];
> +    mainProgram = "logica";
> +    maintainers = [ lib.maintainers.rskew ];
> +  };
> +}

done
