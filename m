From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satellite: init at 0.4.2
Date: Thu, 22 Feb 2024 19:58:16 +0000
Message-ID: <289156.rc1499867717@nixpkgs.nixlore.dev>
In-Reply-To: <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
References: <289156@nixpkgs.nixlore.dev> <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289156#discussion_r1499867717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +, wrapGAppsHook
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "satellite";
> +  version = "0.4.2";
> +
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
we should use the new builder. It also works with older projects still using setup.py.
