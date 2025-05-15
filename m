From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ploomber-extension: disable tests that fail on Darwin
Date: Thu, 15 May 2025 11:01:44 +0000
Message-ID: <407133.rc2090911001@nixpkgs.nixlore.dev>
In-Reply-To: <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
References: <407133@nixpkgs.nixlore.dev> <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407133#discussion_r2090911001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
> @@ -10,14 +9,13 @@
>    ploomber-core,
>    pytestCheckHook,
>    pytest-jupyter,
> +  stdenv,

Nit: `stdenv` should be at the top, right after `lib`.
