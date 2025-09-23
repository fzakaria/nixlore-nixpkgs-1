From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 23 Sep 2025 04:45:46 +0000
Message-ID: <418848.rc2371123070@nixpkgs.nixlore.dev>
In-Reply-To: <418848.rc2353840081@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.rc2353840081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2371123070
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    nodejs
> +    yarn-berry.yarnBerryConfigHook
> +    git
> +    python3
> +    udev
> +    electron_36
> +    yarn-berry
> +    makeWrapper

`strictDeps = true;` can be used to catch and prevent these kinds of mistakes
