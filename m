From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Mon, 05 Aug 2024 09:00:28 +0000
Message-ID: <274052.rc1703782289@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1703782289
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    offlineCache = fetchYarnDeps {
> +      name = "${pname}-yarn-offline-cache";
> +      yarnLock = src + "/yarn.lock";
> +      hash = hashesFile.yarn_offline_cache_hash;
> +    };
> +
> +    yarnLock = src + "/yarn.lock";
> +    packageJSON = ./package.json;

I don't think we need these? I can build the package without setting these.
