From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: 0.1.9-unstable-2025-03-01 -> 0.2.0
Date: Mon, 26 May 2025 15:43:44 +0000
Message-ID: <409543.rc2107584933@nixpkgs.nixlore.dev>
In-Reply-To: <409543.patch.94a3c1a13d87@nixpkgs.nixlore.dev>
References: <409543@nixpkgs.nixlore.dev> <409543.patch.94a3c1a13d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409543#discussion_r2107584933
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
> @@ -14,18 +14,18 @@
> [...]
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "adnano";
>      repo = "wmenu";
> -    rev = "fc69aa6e2bccca461a0bd0c10b448b64ccda1d42";
> -    hash = "sha256-ZssptllD6LPQUinKZime9A1dZJ3CkQvp+DUmk+iyaOA=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
