From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Thu, 27 Mar 2025 09:36:00 +0000
Message-ID: <315400.rc2016070470@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.c10fe0a9c2c1@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.c10fe0a9c2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r2016070470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.softwareheritage.org";
> +    group = "swh";
> +    owner = "devel";
> +    repo = "swh-scanner";
> +    rev = "refs/tags/v${version}";

same
