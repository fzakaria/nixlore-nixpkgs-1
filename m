From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.lifxlan: init at 1.2.8-unstable-2025-01-07
Date: Sun, 01 Dec 2024 20:22:35 +0000
Message-ID: <335445.rc1865004501@nixpkgs.nixlore.dev>
In-Reply-To: <335445.patch.4c39e5d8f37e@nixpkgs.nixlore.dev>
References: <335445@nixpkgs.nixlore.dev> <335445.patch.4c39e5d8f37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335445#discussion_r1865004501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lifxlan/default.nix b/pkgs/development/python-modules/lifxlan/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  setuptools,
> +  bitstring,
> +  ifaddr,
> +}:
> +
> +buildPythonPackage {
> +  pname = "lifxlan";
> +  version = "1.2.7-unstable-2023-10-16";

There have been a few commits lately and master is now at 1.2.8.

Shall we bump that before merge?
