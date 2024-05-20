From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.groq: init at 0.6.0
Date: Mon, 20 May 2024 06:51:14 +0000
Message-ID: <313031.rc1606328338@nixpkgs.nixlore.dev>
In-Reply-To: <313031.patch.5817a48bc4ea@nixpkgs.nixlore.dev>
References: <313031@nixpkgs.nixlore.dev> <313031.patch.5817a48bc4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313031#discussion_r1606328338
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Python client library for the Groq API";
> +    homepage = "https://github.com/groq/groq-python";
> +    changelog = "https://github.com/groq/groq-python/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [];

New packages need a maintainer. Simply add yourself.
