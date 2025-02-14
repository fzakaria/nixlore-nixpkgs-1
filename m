From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feluda: init at 1.3.0
Date: Fri, 14 Feb 2025 23:15:25 +0000
Message-ID: <382154.rc1956830154@nixpkgs.nixlore.dev>
In-Reply-To: <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
References: <382154@nixpkgs.nixlore.dev> <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382154#discussion_r1956830154
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feluda/package.nix b/pkgs/by-name/fe/feluda/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "feluda";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "anistark";
> +    repo = "feluda";
> +    tag = "1.3.0";
> +    hash = "sha256-";

doesn't work like that. You have to put the hash too. sha256- is just the prefix
