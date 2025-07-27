From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 27 Jul 2025 19:11:21 +0000
Message-ID: <424188.rc2234104206@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.0a1c369b7daf@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.0a1c369b7daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2234104206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -59,6 +59,7 @@
>  - The [Neat IP Address Planner](https://spritelink.github.io/NIPAP/) (NIPAP) can now be enabled through [services.nipap.enable](#opt-services.nipap.enable).
>  
>  - [nix-store-veritysetup](https://github.com/nikstur/nix-store-veritysetup-generator), a systemd generator to unlock the Nix Store as a dm-verity protected block device. Available as [boot.initrd.nix-store-veritysetup](options.html#opt-boot.initrd.nix-store-veritysetup.enable).
> +- [Rustical](https://github.com/lennart-k/rustical), a calendar server aiming to be simple, fast and passwordless. Available as [services.rustical](options.html#opt-services.rustical.enable).

```suggestion

- [Rustical](https://github.com/lennart-k/rustical), a calendar server aiming to be simple, fast and passwordless. Available as [services.rustical](options.html#opt-services.rustical.enable).
```
to reduce merge conflicts
