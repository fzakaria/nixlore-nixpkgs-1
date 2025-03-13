From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 13 Mar 2025 18:11:07 +0000
Message-ID: <379091.rc1994082192@nixpkgs.nixlore.dev>
In-Reply-To: <379091.patch.a88d2a5c5493@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.patch.a88d2a5c5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1994082192
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -17,15 +17,18 @@
> [...]
>  let
>    cmakeBuild = import ./cmake.nix args;
>  in
>  {
>    foundationdb73 = cmakeBuild {
> -    version = "7.3.42";
> -    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
> +    version = "7.3.62";

```suggestion
    version = "7.3.63";
```
