From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-service: init at 2.1.2
Date: Sun, 27 Oct 2024 14:56:12 +0000
Message-ID: <288274.rc1818118259@nixpkgs.nixlore.dev>
In-Reply-To: <288274.patch.66f960174376@nixpkgs.nixlore.dev>
References: <288274@nixpkgs.nixlore.dev> <288274.patch.66f960174376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288274#discussion_r1818118259
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-service/package.nix b/pkgs/by-name/mp/mpris-service/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "dbusjs";
> +    repo = "mpris-service";
> +    rev = "v${version}";
> +    hash = "sha256-pm2+nTtwRvB8OsMnPf4bB9c8Bnh+W4cBfTNbztPr2qI=";
> +  };
> +
> +  yarnLock = ./yarn.lock;
> +  packageJSON = ./package.json;

Missing file
