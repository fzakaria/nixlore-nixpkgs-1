From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 6.2.0
Date: Sat, 17 Aug 2024 06:57:30 +0000
Message-ID: <334461.rc1720681374@nixpkgs.nixlore.dev>
In-Reply-To: <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
References: <334461@nixpkgs.nixlore.dev> <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334461#discussion_r1720681374
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "melos-v${version}";
> +    hash = "sha256-QebhZpPK2OBRUH/7cz8g9WGgKiYuFznvBp4xrRjSpVA=";
> +  };
> +in
> +buildDartApplication {
> +  inherit pname version;
> +
> +  src = "${repo}/packages/melos";

Use `sourceRoot` instead.
