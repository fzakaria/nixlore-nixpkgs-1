From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] redwax-tool: 0.9.1 -> 0.9.7
Date: Sun, 29 Dec 2024 12:54:54 +0000
Message-ID: <360341.rc1899126219@nixpkgs.nixlore.dev>
In-Reply-To: <360341.rc1882906447@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev> <360341.rc1882906447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341#discussion_r1899126219
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
> @@ -1,19 +1,19 @@
> [...]
>    pname = "redwax-tool";
> -  version = "0.9.1";
> +  version = "0.9.7";
>  
>    src = fetchsvn {
>      url = "https://source.redwax.eu/svn/redwax/rt/redwax-tool/tags/redwax-tool-${version}/";
> -    sha256 = "sha256-MWSB1AkkRS18UUHGq8EWv3OIXPSVHpmrdD5Eq1VdbkA=";
> +    sha256 = "sha256-fill-me-in";

Yes. Try
```
src = fetchurl {
  url = "https://archive.redwax.eu/dist/rt/redwax-tool-${version}/redwax-tool-${version}.tar.gz";
  hash = "sha256-GYxThKyvgeyQ1ksfRrqvDUC+8j/0WgskMgz2/4qN1R4=";
};
```
