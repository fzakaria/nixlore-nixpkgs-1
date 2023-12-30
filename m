From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 10:06:22 +0000
Message-ID: <277459.rc1438541251@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438465819@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438465819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438541251
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/yarn.lock";
> +      sha256 = "sha256-rV5jKKnbMutaG5o8gRKgs/uoKwbIkxAPIcx6VWG7mm4=";
> +    };
> +
> +    packageJSON = "${src}/package.json";
> +
> +    configurePhase = ''

its kind of magic for me, but without it, it breaks
