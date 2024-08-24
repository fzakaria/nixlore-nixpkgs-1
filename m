From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 24 Aug 2024 06:14:51 +0000
Message-ID: <274052.rc1729780076@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1703782289@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1703782289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1729780076
X-GitHub-Login: TheArcaneBrony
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

Unresolved this conversation, does anyone think it would be possible to address this in favor of https://github.com/NixOS/nixpkgs/issues/320528 and https://github.com/NixOS/nixpkgs/issues/327064?
