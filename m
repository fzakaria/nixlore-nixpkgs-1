From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 11:00:17 +0000
Message-ID: <401753.rc3110130768@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3110130768
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -3,14 +3,15 @@
> [...]
>    graphviz,
>    pkg-config,
>    python3,
>    nix-update-script,
>  }:
>  let
> -  version = "4.2.0";
> +  version = "5.0.0";

After rebasing, worth updating to 5.1.0
