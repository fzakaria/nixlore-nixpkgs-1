From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphlan: init at 0-unstable-2024-08-07
Date: Fri, 14 Mar 2025 09:02:30 +0000
Message-ID: <340256.rc1995156062@nixpkgs.nixlore.dev>
In-Reply-To: <340256@nixpkgs.nixlore.dev>
References: <340256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340256#discussion_r1995156062
X-GitHub-Login: FliegendeWurst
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

So I had another look, and this looks more like an application?
In which case it goes in pkgs/by-name, using buildPythonApplication.
