From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 09:38:00 +0000
Message-ID: <350041.rc1818023514@nixpkgs.nixlore.dev>
In-Reply-To: <350041.rc1818022483@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.rc1818022483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818023514
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonOlder,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  stravalib,
> +  beautifulsoup4,
> +  setuptools,
> +  setuptools-scm,
> +}:

Addressed in 57b4a24f4d4d
