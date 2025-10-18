From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: 1.10.0 -> 1.12.0
Date: Sat, 18 Oct 2025 00:46:31 +0000
Message-ID: <395973.rc2441485127@nixpkgs.nixlore.dev>
In-Reply-To: <395973.patch.e8b5367aa9b0@nixpkgs.nixlore.dev>
References: <395973@nixpkgs.nixlore.dev> <395973.patch.e8b5367aa9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395973#discussion_r2441485127
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
> @@ -10,28 +10,22 @@
> [...]
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "LazyT";
>      repo = "ubpm";
>      rev = finalAttrs.version;
> -    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
> +    hash = "sha256-XymrRkN7dBc0174D3wigRj682kI4SQNy+d7TCuGcRbE=";

```suggestion
    hash = "sha256-lS9SVWTk7Obr3g9YsqJcEL+4dxzTQ+Z98C3lFEsn3Tw=";
```
