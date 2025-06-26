From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Thu, 26 Jun 2025 08:31:21 +0000
Message-ID: <385824.rc2168508049@nixpkgs.nixlore.dev>
In-Reply-To: <385824.patch.358f9287bb31@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev> <385824.patch.358f9287bb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824#discussion_r2168508049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonOlder,
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +  hatchling,
> +  sphinx,
> +  libclang,
> +  strictyaml,
> +  clang,

I recommend you to sort inputs in the order of apparition (leaving `lib` at the top).
