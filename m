From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] new python package spectra: init at 0.0.11
Date: Tue, 05 Nov 2024 17:54:44 +0000
Message-ID: <347979.rc1829786406@nixpkgs.nixlore.dev>
In-Reply-To: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev> <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979#discussion_r1829786406
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'" ];
> +
> +  pythonImportsCheck = [ "spectra" ];
> +
> +  meta = {
> +    description = "Spectra is a Python library that makes color math, color scales, and color-space conversion easy";

```suggestion
    description = "Python library for color math, color scales, and color-space conversion";
```
