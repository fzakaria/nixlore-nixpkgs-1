From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bavarder: init at 1.0.0-unstable-2024-03-23
Date: Thu, 22 Feb 2024 00:07:52 +0000
Message-ID: <290501.rc1498459854@nixpkgs.nixlore.dev>
In-Reply-To: <290501.patch.c198ae7f9ea4@nixpkgs.nixlore.dev>
References: <290501@nixpkgs.nixlore.dev> <290501.patch.c198ae7f9ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290501#discussion_r1498459854
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bavarder/package.nix b/pkgs/by-name/ba/bavarder/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +, python3Packages
> +, wrapGAppsHook4
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "bavarder";
> +  version = "unstable-2024-02-02";
> +  format = "other";

```suggestion
  version = "0-unstable-2024-02-02";
  pyproject = false;
```
