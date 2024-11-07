From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Thu, 07 Nov 2024 09:36:43 +0000
Message-ID: <353121.rc1832356751@nixpkgs.nixlore.dev>
In-Reply-To: <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev> <353121.patch.fd8506f99748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#discussion_r1832356751
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +python3.pkgs.buildPythonApplication rec {

```suggestion
  python3Packages,
}:
python3Packages.buildPythonApplication rec {
```

It's better to conform the docs.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
