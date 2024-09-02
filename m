From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Mon, 02 Sep 2024 09:40:08 +0000
Message-ID: <326932.rc1740621693@nixpkgs.nixlore.dev>
In-Reply-To: <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev> <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#discussion_r1740621693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -1,20 +1,28 @@
> [...]
> +    owner = "filebrowser";
> +    repo = "filebrowser";
> +    rev = "v${version}";
> +    hash = "sha256-zLM1fLrucIhzGdTTDu81ZnTIipK+iRnPhgfMiT1P+yg=";
> +  };
> +
> +
>    frontend = buildNpmPackage rec {

```suggestion
  };

  frontend = buildNpmPackage rec {
```
