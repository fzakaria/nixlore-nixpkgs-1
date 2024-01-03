From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Wed, 03 Jan 2024 00:01:45 +0000
Message-ID: <277814.rc1439967862@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1438769537@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1438769537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1439967862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = version;
> +
> +  srcs = [
> +    src
> +    commonLibsSrc
> +    commonUtilsSrc
> +  ];
> +  sourceRoot = src.name;

ah, I see, when specifying srcs this is required
