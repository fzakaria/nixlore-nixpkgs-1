From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djoser: init at 2.3.1
Date: Sun, 22 Jun 2025 04:12:54 +0000
Message-ID: <418489.rc2160216555@nixpkgs.nixlore.dev>
In-Reply-To: <418489.patch.3accd8f7ecd7@nixpkgs.nixlore.dev>
References: <418489@nixpkgs.nixlore.dev> <418489.patch.3accd8f7ecd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418489#discussion_r2160216555
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-xPhf7FiJSq5bHfAU5RKbobgnsRh/6cLcXP6vfrLdzJA=";
> +  };
> +
> +  buildInputs = [
> +    django
> +    djangorestframework-simplejwt
> +    social-auth-app-django
> +  ];

Oh sorry, didn't see this one
