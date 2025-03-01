From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:53:21 +0000
Message-ID: <386013.rc1976424550@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976424550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symbolic/default.nix b/pkgs/development/python-modules/symbolic/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "getsentry";
> +    repo = "symbolic";
> +    tag = version;
> +    hash = "sha256-3u4MTzaMwryGpFowrAM/MJOmnU8M+Q1/0UtALJib+9A=";
> +    forceFetchGit = true;

Why?
