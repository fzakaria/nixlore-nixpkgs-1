From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-chilanka: init at 1.7
Date: Fri, 17 Nov 2023 13:20:08 +0000
Message-ID: <264555.rc1397293781@nixpkgs.nixlore.dev>
In-Reply-To: <264555.rc1397233565@nixpkgs.nixlore.dev>
References: <264555@nixpkgs.nixlore.dev> <264555.rc1397233565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264555#discussion_r1397293781
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smc-chilanka/default.nix b/pkgs/data/fonts/smc-chilanka/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "chilanka";
> +    rev = "Version${version}";
> +    hash = "sha256-VvotRUQks8vUqJOcYHqy6cuwaAKYg4OqtiAjaBIdBRk=";
> +  };
> +
> +  nativeBuildInputs = [ gnumake python3Packages.fontmake ];
> +
> +  buildFlags = [ "otf" ] + lib.optional truetype "ttf";

yup, just noticed it. fixed now 😅
