From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Sun, 23 Feb 2025 23:59:05 +0000
Message-ID: <356174.rc1966939241@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc1966938688@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc1966938688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1966939241
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "kubernetes-validate";
> +  version = "1.31.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "willthames";
> +    repo = "kubernetes-validate";
> +    rev = "v${version}";

sry, lost in rebase
