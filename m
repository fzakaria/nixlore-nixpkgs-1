From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: init at 2024.2.29-2
Date: Mon, 11 Mar 2024 00:15:17 +0000
Message-ID: <294870.rc1519021679@nixpkgs.nixlore.dev>
In-Reply-To: <294870.patch.cb7d6b4b48b9@nixpkgs.nixlore.dev>
References: <294870@nixpkgs.nixlore.dev> <294870.patch.cb7d6b4b48b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294870#discussion_r1519021679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +, desktop-file-utils
> +, libadwaita
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "varia";
> +  version = "2024.2.29-2";
> +  format = "other";

```suggestion
  pyproject = false;
```

Update your docs:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
