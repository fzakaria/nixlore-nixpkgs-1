From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyside6-fluent-widgets: init at 1.8.1
Date: Mon, 16 Jun 2025 17:37:51 +0000
Message-ID: <415446.rc2150519745@nixpkgs.nixlore.dev>
In-Reply-To: <415446.patch.ffb1eb55aeda@nixpkgs.nixlore.dev>
References: <415446@nixpkgs.nixlore.dev> <415446.patch.ffb1eb55aeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415446#discussion_r2150519745
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pyside6,
> +  pysidesix-frameless-window,
> +  darkdetect,
> +}:
> +
> +buildPythonPackage {
> +  pname = "pyside6-fluent-widgets";
> +  version = "1.8.1-unstable-2025-06-01";

Can you add a comment saying why we don't simply use `1.8.1` please?
