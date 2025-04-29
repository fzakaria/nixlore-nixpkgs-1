From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 07:37:46 +0000
Message-ID: <388735.rc2065706620@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065706620
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +

```suggestion
  #dependencies
```

Let's be consistent in all the new files. Either you add the same structure everywhere, either you don't but try to avoid mixing the patterns.
