From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pom: 0-unstable-2024-04-29 -> 0.1.0-unstable-2024-05-17
Date: Thu, 11 Jul 2024 08:18:44 +0000
Message-ID: <326227.rc1673605514@nixpkgs.nixlore.dev>
In-Reply-To: <326227.patch.3f8e3846c6d0@nixpkgs.nixlore.dev>
References: <326227@nixpkgs.nixlore.dev> <326227.patch.3f8e3846c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326227#discussion_r1673605514
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pom/package.nix b/pkgs/by-name/po/pom/package.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "pom";
> -  version = "0-unstable-2024-04-29";
> +  version = "0.1.0";

```suggestion
  version = "0.1.0-unstable-2024-05-17";
```

https://github.com/maaslalani/pom/releases/tag/v0.1.0 refers to a8a2da7043f222b9c849d1ea93726433980469c0.
