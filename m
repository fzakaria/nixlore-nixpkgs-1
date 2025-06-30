From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Mon, 30 Jun 2025 17:16:57 +0000
Message-ID: <404962.rc2175551685@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2175551685
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pkgs,
> +  playwright-driver,
> +  python3Packages,
> +  uwsgi,
> +}:
> +let
> +  pname = "linkding";
> +  version = "1.36.0";

```suggestion
  version = "1.41.0";
```

It's probably a good idea to update to the latest release first of all, as there seem to have been some major changes in the meantime (e.g. https://github.com/sissbruecker/linkding/commit/2d3bd13a12fd826465d5286f132bb48d8c531676)
