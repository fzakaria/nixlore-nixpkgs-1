From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: add symlinks for compatability
Date: Mon, 24 Jun 2024 09:18:13 +0000
Message-ID: <317032.rc1650659801@nixpkgs.nixlore.dev>
In-Reply-To: <317032.patch.d187d9b54a31@nixpkgs.nixlore.dev>
References: <317032@nixpkgs.nixlore.dev> <317032.patch.d187d9b54a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317032#discussion_r1650659801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
> @@ -25,6 +25,29 @@ rustPlatform.buildRustPackage rec {
>      inherit (nixosTests.lvm2) lvm-thinpool-linux-latest;
>    };
> 
> +  # required for compatability reasons with  =< 0.9.0

```suggestion
  # required for config compatibility with configs done pre 0.9.0
  # see https://github.com/NixOS/nixpkgs/issues/317018
```
