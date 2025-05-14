From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Wed, 14 May 2025 20:35:19 +0000
Message-ID: <402220.rc2089703256@nixpkgs.nixlore.dev>
In-Reply-To: <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2089703256
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  umu-launcher,
> +  wrapGAppsHook3,
> +  xdg-user-dirs,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "faugus-launcher";
> +  version = "1.4.4";

```suggestion
  version = "1.5.1";
```
