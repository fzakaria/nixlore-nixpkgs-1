From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-parallel-executor: init at 0.3.0
Date: Sat, 03 May 2025 13:10:31 +0000
Message-ID: <398423.rc2072392400@nixpkgs.nixlore.dev>
In-Reply-To: <398423.patch.6bd72ea41a2f@nixpkgs.nixlore.dev>
References: <398423@nixpkgs.nixlore.dev> <398423.patch.6bd72ea41a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398423#discussion_r2072392400
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-parallel-executor/default.nix b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  setuptools,
> +  scspell,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colcon-parallel-executor";
> +  version = "0.3.0";

```suggestion
  version = "0.3.0";
  pyproject = true;

```
