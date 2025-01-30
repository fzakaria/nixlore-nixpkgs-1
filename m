From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 19:53:30 +0000
Message-ID: <378103.rc1936199149@nixpkgs.nixlore.dev>
In-Reply-To: <378103.r2584887057@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev> <378103.r2584887057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#discussion_r1936199149
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/snarkvm/default.nix b/pkgs/applications/blockchains/snarkvm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --skip=package::deploy::tests::test_deploy_with_import \
> +      --skip=package::clean::tests::test_clean_with_import \
> +      --skip=package::run::tests::test_run_with_import \
> +      --skip=package::build::tests::test_build_with_import
> +  '';
> +
> +  meta = with lib; {
> +    description = "zero-knowledge virtual machine (zk-VM)";

Proper capitalization
```suggestion
    description = "Zero-knowledge virtual machine";
```
