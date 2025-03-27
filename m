From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Thu, 27 Mar 2025 09:36:21 +0000
Message-ID: <315400.rc2016071051@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.7c04f0b5a70b@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.7c04f0b5a70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r2016071051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-web-client/default.nix b/pkgs/development/python-modules/swh-web-client/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.softwareheritage.org";
> +    group = "swh";
> +    owner = "devel";
> +    repo = "swh-web-client";
> +    rev = "refs/tags/v${version}";

same
