From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Fri, 28 Feb 2025 08:08:35 +0000
Message-ID: <385587.rc1974979939@nixpkgs.nixlore.dev>
In-Reply-To: <385587.rc1974438099@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.rc1974438099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r1974979939
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hoytech";
> +    repo = "strfry";
> +    rev = "1.0.4";
> +    sha256 = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;
> +  };

Done, thanks!
