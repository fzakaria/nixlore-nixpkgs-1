From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 11:24:09 +0000
Message-ID: <336221.rc1724886231@nixpkgs.nixlore.dev>
In-Reply-To: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724886231
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -96,7 +97,7 @@ buildDotnetModule rec {
>            runCommand "${pname}-test-${name}"
>              {
>                # TODO: use finalAttrs when buildDotnetModule has support

```suggestion
```
