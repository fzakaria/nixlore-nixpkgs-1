From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inko: 0.15.0 -> 0.18.1
Date: Fri, 28 Mar 2025 09:53:03 +0000
Message-ID: <393949.rc2018272008@nixpkgs.nixlore.dev>
In-Reply-To: <393949.patch.31454fdc7bf7@nixpkgs.nixlore.dev>
References: <393949@nixpkgs.nixlore.dev> <393949.patch.31454fdc7bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393949#discussion_r2018272008
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
> @@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    nativeBuildInputs = [
> -    llvm_16
> +    llvm_17
>      makeWrapper
>    ];

Could you please add the ngi team to the maintainers and also add [update scripts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) to `inko` and `ivm`?

```nix
meta.maintainers = [ lib.maintainers.feathecutie ] ++ lib.teams.ngi.members;
```
