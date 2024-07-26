From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Fri, 26 Jul 2024 08:38:38 +0000
Message-ID: <330017.rc1692712391@nixpkgs.nixlore.dev>
In-Reply-To: <330017.patch.64edc7f00fea@nixpkgs.nixlore.dev>
References: <330017@nixpkgs.nixlore.dev> <330017.patch.64edc7f00fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330017#discussion_r1692712391
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md b/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md
> @@ -0,0 +1,37 @@
> [...]
> +## Enabling the feature {#sec-automatic-boot-assessment-enable}
> +
> +The feature can be enabled by toogling the [boot.loader.systemd-boot.bootCounting](#opt-boot.loader.systemd-boot.bootCounting.enable) option.
> +
> +## The boot-complete.target unit {#sec-automatic-boot-assessment-boot-complete-target}
> +
> +A *successful boot* for an entry is defined in terms of the `boot-complete.target` synchronisation point. It is up to the user to schedule all necessary units for the machine to be considered successfully booted before that synchronisation point.
> +For example, if you are running `nsd`, an authoritative DNS server on a machine and you want to be sure that a *good* entry is an entry where that DNS server is started successfully. A configuration for that NixOS machine could look like that:

```suggestion
For example, if you are running `nsd`, an authoritative DNS server, on a machine and you want to be sure that a *good* entry is an entry where that DNS server is started successfully. A configuration for that NixOS machine could look like that:
```
