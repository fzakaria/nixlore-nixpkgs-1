From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rHttp: init at unstable-2024-04-28
Date: Mon, 13 May 2024 06:48:06 +0000
Message-ID: <311116.rc1597954830@nixpkgs.nixlore.dev>
In-Reply-To: <311116.rc1597745341@nixpkgs.nixlore.dev>
References: <311116@nixpkgs.nixlore.dev> <311116.rc1597745341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311116#discussion_r1597954830
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rHttp/package.nix b/pkgs/by-name/rh/rHttp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-NR1q44IUSME+x1EOcnXXRoIXw8Av0uH7iXhD+cdd99I=";
> +
> +  meta = with lib; {
> +    description = "Go REPL for HTTP";
> +    homepage = "https://github.com/1buran/rHttp";
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ luftmensch-luftmensch ];

@nbraud Done!
