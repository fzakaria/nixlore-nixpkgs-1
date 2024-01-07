From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Sun, 07 Jan 2024 10:39:40 +0000
Message-ID: <279285.rc1443979675@nixpkgs.nixlore.dev>
In-Reply-To: <279285.patch.302dc9deb2f5@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev> <279285.patch.302dc9deb2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#discussion_r1443979675
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
> @@ -1,102 +1,56 @@
> [...]
> +  version = "1.30.1";
>  
> -  src = fetchurl {
> -    url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
> -    sha256 = "sha256-ul/l7jsqg5UofiSu8gzm4Xg0z46HcRfmyqysamiKbFM=";
> +  src = fetchzip {
> +    url = "https://download.eclipse.org/jdtls/milestones/${finalAttrs.version}/jdt-language-server-${finalAttrs.version}-${timestamp}.tar.gz";
> +    sha256 = "sha256-q9fop1SGEOb2cOB2YB95eSHJTtsaTANimdp0PWEQ8kc=";

```suggestion
    hash = "sha256-q9fop1SGEOb2cOB2YB95eSHJTtsaTANimdp0PWEQ8kc=";
```
