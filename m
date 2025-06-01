From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 08:27:08 +0000
Message-ID: <410846.rc2118878698@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.14918d8f887b@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.14918d8f887b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2118878698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  libusb1,
> +  importlib-resources,
> +  setuptools,
> +  setuptools-scm,
> +  tomli,
> +  wheel,

```suggestion
```
This one is unused.
