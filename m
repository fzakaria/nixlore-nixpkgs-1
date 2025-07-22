From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(regreet): missing username attribute
Date: Tue, 22 Jul 2025 18:04:13 +0000
Message-ID: <404116.rc2223408200@nixpkgs.nixlore.dev>
In-Reply-To: <404116.patch.5253b1484f7c@nixpkgs.nixlore.dev>
References: <404116@nixpkgs.nixlore.dev> <404116.patch.5253b1484f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404116#discussion_r2223408200
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -155,27 +155,47 @@ in
> [...]
> +              "/var/cache/regreet".d = defaultConfig;
> +            };
>        in
> -      {
> -        "/var/log/regreet".d = defaultConfig;
> -      }
> -      // dataDir;
> +      { "/var/log/regreet".d = defaultConfig; } // dataDir;

Same here
