From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 08:03:20 +0000
Message-ID: <388735.rc2065744007@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2065706868@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2065706868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065744007
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +

Fixed, thanks.
