From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphlan: init at 0-unstable-2024-08-07
Date: Sat, 15 Mar 2025 07:32:07 +0000
Message-ID: <340256.rc1996630581@nixpkgs.nixlore.dev>
In-Reply-To: <340256.rc1995156062@nixpkgs.nixlore.dev>
References: <340256@nixpkgs.nixlore.dev> <340256.rc1995156062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340256#discussion_r1996630581
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphlan/default.nix b/pkgs/development/python-modules/graphlan/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  biopython,
> +  matplotlib,
> +  scipy,
> +}:
> +
> +buildPythonPackage rec {

Just checked the dependents listed on GitHub, you seem to be correct. I'll move it there when I get to updating everything.
