From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-contract: init at 2.3.2
Date: Sat, 15 Mar 2025 12:01:51 +0000
Message-ID: <390087.rc1996803610@nixpkgs.nixlore.dev>
In-Reply-To: <390087.rc1996792618@nixpkgs.nixlore.dev>
References: <390087@nixpkgs.nixlore.dev> <390087.rc1996792618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390087#discussion_r1996803610
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-contract/default.nix b/pkgs/development/python-modules/netbox-contract/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mlebreuil";
> +    repo = "netbox-proxbox";
> +    tag = "v${version}";
> +    hash = "";

:joy: knew I forgot something :joy: Sorry for that
