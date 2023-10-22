From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hsa-amd-aqlprofile-bin: 5.7.0 -> 5.7.1
Date: Sun, 22 Oct 2023 19:56:15 +0000
Message-ID: <262750.rc1367961259@nixpkgs.nixlore.dev>
In-Reply-To: <262750.patch.a593ca397301@nixpkgs.nixlore.dev>
References: <262750@nixpkgs.nixlore.dev> <262750.patch.a593ca397301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262750#discussion_r1367961259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix b/pkgs/development/rocm-modules/5/hsa-amd-aqlprofile-bin/default.nix
> @@ -1,23 +1,19 @@
> [...]
>  let
> -  prefix = "hsa-amd-aqlprofile";
> -  version = "5.7.0";
> -  major = lib.versions.major version;
> -  minor = lib.versions.minor version;
> -  patch = lib.versions.patch version;
> -  magic = lib.strings.concatStrings (lib.strings.intersperse "0" (lib.versions.splitVersion version));
> +  updateScript = callPackage ./update.nix { };

```suggestion
```
