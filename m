From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 20:27:29 +0000
Message-ID: <371541.rc1960547060@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960499310@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960499310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960547060
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beangulp/default.nix b/pkgs/development/python-modules/beangulp/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  python-magic,
> +  pytestCheckHook,
> +  regex,
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "beangulp";
> +  version = "0.2.0-unstable-2025-01-02";

None, didn't noticed that new release was tagged, updated package to use it.
