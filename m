From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sx: add desktop file and providedSessions
Date: Sat, 10 Aug 2024 18:14:08 +0000
Message-ID: <333678.rc1712684460@nixpkgs.nixlore.dev>
In-Reply-To: <333678.patch.2c43dd5d82ad@nixpkgs.nixlore.dev>
References: <333678@nixpkgs.nixlore.dev> <333678.patch.2c43dd5d82ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333678#discussion_r1712684460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
> @@ -1,18 +1,21 @@
> [...]
>    pname = "sx";
>    version = "3.0";
>  
>    src = fetchFromGitHub {
>      owner = "earnestly";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

```suggestion
    repo = "sx";
```
