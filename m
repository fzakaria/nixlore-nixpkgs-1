From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-info: unstable-2024-01-05 -> 0.0.1
Date: Fri, 03 May 2024 14:41:04 +0000
Message-ID: <308759.rc1589303754@nixpkgs.nixlore.dev>
In-Reply-To: <308759.patch.db580259b023@nixpkgs.nixlore.dev>
References: <308759@nixpkgs.nixlore.dev> <308759.patch.db580259b023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308759#discussion_r1589303754
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -1,14 +1,17 @@
> [...]
> +  version = "0.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "mikesart";
>      repo = "inotify-info";
> -    rev = "a7ff6fa62ed96ec5d2195ef00756cd8ffbf23ae1";
> -    hash = "sha256-yY+hjdb5J6dpFkIMMUWvZlwoGT/jqOuQIcFp3Dv+qB8=";
> +    rev = "6abef0e9e7638d16bbe59cfd88c72b680699fe34";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
