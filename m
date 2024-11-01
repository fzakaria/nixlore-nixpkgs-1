From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: establish java team
Date: Fri, 01 Nov 2024 23:56:52 +0000
Message-ID: <352938.rc1826385553@nixpkgs.nixlore.dev>
In-Reply-To: <352938.patch.c04d7170e047@nixpkgs.nixlore.dev>
References: <352938@nixpkgs.nixlore.dev> <352938.patch.c04d7170e047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352938#discussion_r1826385553
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -206,6 +206,11 @@ pkgs/data/misc/cacert/ @ajs124 @lukegb @mweinelt
>  pkgs/development/libraries/nss/ @ajs124 @lukegb @mweinelt
>  pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
>  
> +# Java
> +/doc/languages-frameworks/java.section.md @NixOS/java

```suggestion
/doc/languages-frameworks/java.section.md @NixOS/java
/doc/languages-frameworks/gradle.section.md @NixOS/java
```
