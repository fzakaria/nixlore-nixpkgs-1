From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sun, 05 Jan 2025 11:20:37 +0000
Message-ID: <331011.rc1903249265@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1903249265
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      llvmPackages = llvmPackages_16;
> +      hash = "sha256-iuU1fzkbJxI+0N1PiLQM013Pd1bzrgqkbIyTxo5gB2I=";
> +    };
> +    "0.12.1" = {
> +      llvmPackages = llvmPackages_17;
> +      hash = "sha256-C56jyVf16Co/XCloMLSRsbG9r/gBc8mzCdeEMHV2T2s=";
> +    };
> +    "0.13" = {

```suggestion
    "0.13.0" = {
```
