From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:47:40 +0000
Message-ID: <365854.rc1888869964@nixpkgs.nixlore.dev>
In-Reply-To: <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.patch.64dd5e5b5475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888869964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Create symlink for libpam.so.0

```suggestion
    # ....
```
I can see what the code is doing but I wouldn't have a clue why this was done and why eg. the rpath in the executable is not enough.
