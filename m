From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badwolf: 1.2.2 -> 1.3.0
Date: Fri, 02 Feb 2024 05:14:23 +0000
Message-ID: <269354.rc1475547450@nixpkgs.nixlore.dev>
In-Reply-To: <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
References: <269354@nixpkgs.nixlore.dev> <269354.patch.cdbd36d59704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269354#discussion_r1475547450
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
> @@ -1,38 +1,37 @@
> [...]
> +  version = "1.3.0";
>  
> -  src = fetchgit {
> -    url = "git://hacktivis.me/git/badwolf.git";
> -    rev = "v${version}";
> -    hash = "sha256-HfAsq6z+1kqMAsNxJjWJx9nd2cbv0XN4KRS8cYuhOsQ=";
> +  src = fetchurl {
> +    url = "https://hacktivis.me/releases/${pname}-${version}.tar.gz";

```suggestion
    url = "https://hacktivis.me/releases/badwolf-${version}.tar.gz";
```
