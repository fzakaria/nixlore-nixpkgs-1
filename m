From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 08:47:07 +0000
Message-ID: <277459.rc1438515940@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438468114@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438468114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438515940
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    pname = "treedome-ui";
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/yarn.lock";
> +      sha256 = "sha256-rV5jKKnbMutaG5o8gRKgs/uoKwbIkxAPIcx6VWG7mm4=";
> +    };
> +
> +    packageJSON = "${src}/package.json";

btw, what about the yarn.lock, should I do the same too?

update:
guess not https://github.com/NixOS/nixpkgs/blob/890d5d2b2a2cc2e7b026ff4882095874c29d0f6e/pkgs/development/tools/prettierd/default.nix#L20-L23
