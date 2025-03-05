From: "naufik" <naufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Wed, 05 Mar 2025 10:10:46 +0000
Message-ID: <335519.rc1981092418@nixpkgs.nixlore.dev>
In-Reply-To: <335519.rc1912058268@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.rc1912058268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1981092418
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    packaging
> +    pydantic
> +    requests
> +    typing-extensions
> +    requests-mock

Sorry, hectic start of the year but I'll get looking into this one again. No, it's not used at runtime.
