From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Thu, 03 Jul 2025 07:41:42 +0000
Message-ID: <421980.rc2182091309@nixpkgs.nixlore.dev>
In-Reply-To: <421980.patch.cf89abfad2c3@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev> <421980.patch.cf89abfad2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#discussion_r2182091309
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw-app/package.nix b/pkgs/by-name/ex/excalidraw-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "excalidraw";
> +    repo = "excalidraw";
> +    rev = "v${version}";
> +    hash = "sha256-Nfzh5rNvHP7R418PP44FXD7xNenzmzMHu7RLAdJsE/c=";
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";

```suggestion
    yarnLock = "${finalAttrs.src}/yarn.lock";
```
