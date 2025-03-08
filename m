From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Sat, 08 Mar 2025 14:22:30 +0000
Message-ID: <384207.c2708307457@nixpkgs.nixlore.dev>
In-Reply-To: <384207@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#issuecomment-2708307457
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/fv0xffw7gv6wp5qpmz7vqcf3ly0h5zgz-boot.json.drv', but I am a 'aarch64-darwin' with features {apple-virt, benchmark, big-parallel, ca-derivations, nixos-test}

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/384207

--------- Report for 'aarch64-darwin' ---------
5 packages failed to build:
tests.devShellTools.nixos tests.testers.lycheeLinkCheck.network tests.testers.nixosTest-example tests.testers.runNixOSTest-example tests.trivial-builders.references

error: build log of '/nix/store/nhbnk2zaqi9nxzd82zcrcwr45q15qxdq-vm-test-run-docker-tools-nix-shell.drv^*' is not available
error: build log of '/nix/store/sv1rgn9f3l23jvnic3dls6318knrwrmp-vm-test-run-docker-tools-nix-shell' is not available
error: build log of '/nix/store/anbpanhipnyi5v4r8mg21rk4l7xrc7fn-vm-test-run-testers-lychee-link-check-run.drv^*' is not available
error: build log of '/nix/store/2zf2bahsbz4ilisak57iyvfjgpq1wi40-vm-test-run-testers-lychee-link-check-run' is not available
error: build log of '/nix/store/dn01lrnmibbgqaz731bnbchbcv760w5w-vm-test-run-nixosTest-test.drv^*' is not available
error: build log of '/nix/store/ilw43mzvlg8iigsil8slj0mpk9i56md7-vm-test-run-nixosTest-test' is not available
error: build log of '/nix/store/3656idnzvv2k348w42pjrk8dny1p1kxl-vm-test-run-runNixOSTest-test.drv^*' is not available
error: build log of '/nix/store/70jilqs9l0y8psy7xjpg3q1jc6m320wl-vm-test-run-runNixOSTest-test' is not available
error: build log of '/nix/store/mdk61wah3cym7v23265az8hkz0hm5fxv-vm-test-run-nixpkgs-trivial-builders-references.drv^*' is not available
error: build log of '/nix/store/0lj9ynxspc820hn7hg5q4nyx8jbja5jz-vm-test-run-nixpkgs-trivial-builders-references' is not available
```
this is probably the expected outcome
