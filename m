From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Sat, 26 Apr 2025 19:41:54 +0000
Message-ID: <387173.rc2061563293@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r2061563293
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1346,6 +1350,10 @@ dockerTools.buildLayeredImage {
>  []{#ssec-pkgs-dockerTools-buildNixShellImage-arguments}
>  ## buildNixShellImage {#ssec-pkgs-dockerTools-buildNixShellImage}
>  
> +::: {.warning}
> +Deprecated in favor of `streamNixShellImage` + `writeImageStream`.

Please link to the docs here and in the other warning, otherwise it will be cumbersome to find what this refers to.
