From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.4 -> 1.6.5, opensnitch-ui: 1.6.4 -> 1.6.5
Date: Fri, 09 Feb 2024 09:50:07 +0000
Message-ID: <276468.c1935621065@nixpkgs.nixlore.dev>
In-Reply-To: <276468@nixpkgs.nixlore.dev>
References: <276468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276468#issuecomment-1935621065
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dont know how to fix this nixos manual error yet

```
       error: attribute 'services' missing

       at /nix/store/g98g0sg6w7jcak14cckfwdc9hnq5ppj7-nixos/modules/services/security/opensnitch.nix:6:9:

            5| let
            6|   cfg = config.services.opensnitch;
             |         ^
            7|   format = pkgs.formats.json {};
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.

error: builder for '/nix/store/n9qmydpszxdn9x1fxbqg26n6px19p6hf-lazy-options.json.drv' failed with exit code 1;
       last 10 log lines:
       >
       >             5| let
       >             6|   cfg = config.services.opensnitch;
       >              |         ^
       >             7|   format = pkgs.formats.json {};
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       > 
       For full logs, run 'nix log /nix/store/n9qmydpszxdn9x1fxbqg26n6px19p6hf-lazy-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/y6b23j3hkh1w2m7nhw5l43xqym0zs4vm-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g34z9z09xb5vxzh2ib90npji76zc9hrp-nixos-manual-html.drv' failed to build
Error: Process completed with exit code 1.
```
