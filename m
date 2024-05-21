From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inja: init at 3.4.0
Date: Tue, 21 May 2024 08:25:19 +0000
Message-ID: <312868.rc1607871568@nixpkgs.nixlore.dev>
In-Reply-To: <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
References: <312868@nixpkgs.nixlore.dev> <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312868#discussion_r1607871568
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inja/package.nix b/pkgs/by-name/in/inja/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "inja";
> +  version = "3.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pantor";
> +    repo = "inja";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-B1EaR+qN32nLm3rdnlZvXQ/dlSd5XSc+5+gzBTPzUZU=";

```suggestion
    hash = "sha256-B1EaR+qN32nLm3rdnlZvXQ/dlSd5XSc+5+gzBTPzUZU=";
```
