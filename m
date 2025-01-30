From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 19:54:56 +0000
Message-ID: <378103.rc1936200931@nixpkgs.nixlore.dev>
In-Reply-To: <378103.r2584887057@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev> <378103.r2584887057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#discussion_r1936200931
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/snarkvm/default.nix b/pkgs/applications/blockchains/snarkvm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --skip=package::run::tests::test_run_with_nested_imports \
> +      --skip=package::deploy::tests::test_deploy_with_import \
> +      --skip=package::clean::tests::test_clean_with_import \
> +      --skip=package::run::tests::test_run_with_import \
> +      --skip=package::build::tests::test_build_with_import
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
[Avoid `with lib;`](#208242)
