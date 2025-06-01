From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 12:53:05 +0000
Message-ID: <410846.rc2119125386@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2119125386
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pyserial,
> +  pytestCheckHook,
> +  pyusb,
> +  pyyaml,
> +  scipy,
> +  setuptools,
> +  setuptools-scm,
> +  udevCheckHook,

Consider sorting these inputs in the order of apparition in the derivation.
