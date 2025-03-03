From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stremio: fix license, move to by-name, refactor, add maintainer
Date: Mon, 03 Mar 2025 05:33:31 +0000
Message-ID: <383674.rc1976900103@nixpkgs.nixlore.dev>
In-Reply-To: <383674.patch.d44324b54316@nixpkgs.nixlore.dev>
References: <383674@nixpkgs.nixlore.dev> <383674.patch.d44324b54316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383674#discussion_r1976900103
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio/package.nix b/pkgs/by-name/st/stremio/package.nix
> @@ -3,39 +3,41 @@
> [...]
>    version = "4.4.168";
>  
>    src = fetchFromGitHub {
>      owner = "Stremio";
> -    repo = pname;
> -    rev = "v${version}";
> -    fetchSubmodules = true;
> +    repo = finalAttrs.pname;

```suggestion
    repo = "stremio-shell";
```
using pname is considered an anti pattern
