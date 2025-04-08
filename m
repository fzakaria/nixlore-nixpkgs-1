From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: modernize
Date: Tue, 08 Apr 2025 00:54:07 +0000
Message-ID: <396891.rc2032213876@nixpkgs.nixlore.dev>
In-Reply-To: <396891.patch.0b2d1c35b187@nixpkgs.nixlore.dev>
References: <396891@nixpkgs.nixlore.dev> <396891.patch.0b2d1c35b187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396891#discussion_r2032213876
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
> @@ -14,14 +14,14 @@
> [...]
>    pname = "gftp";
>    version = "2.9.1b";
>  
>    src = fetchFromGitHub {
>      owner = "masneyb";
> -    repo = pname;
> -    tag = version;
> +    repo = finalAttrs.pname;

```suggestion
    repo = "gftp";
```
#277994
