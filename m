From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix eval error `option accessed but not defined`
Date: Sat, 19 Apr 2025 05:53:01 +0000
Message-ID: <399966.c2816556244@nixpkgs.nixlore.dev>
In-Reply-To: <399966@nixpkgs.nixlore.dev>
References: <399966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399966#issuecomment-2816556244
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
… while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/cf4381kiabhj0jv0vz4jz24g6fn65ahf-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/cf4381kiabhj0jv0vz4jz24g6fn65ahf-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/cf4381kiabhj0jv0vz4jz24g6fn65ahf-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/cf4381kiabhj0jv0vz4jz24g6fn65ahf-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."direnv/direnv.toml".source':

	error: The option `environment.etc."direnv/direnv.toml".source' was accessed but has no value defined. Try setting the option.
```
