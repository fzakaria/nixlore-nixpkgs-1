From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Mon, 07 Oct 2024 20:01:45 +0000
Message-ID: <344327.rc1790802635@nixpkgs.nixlore.dev>
In-Reply-To: <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.patch.73011ba96fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1790802635
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +        Make Windows bootable from systemd-boot. This option is not necessary when Windows and
> +        NixOS use the same EFI System Partition (ESP). In that case, Windows will automatically be
> +        detected by systemd-boot.
> +
> +        However, if Windows is installed on a separate drive or ESP, you can use this option to add
> +        a menu entry for each installation manually.
> +
> +        The attribute name is the title of the menu entry.

```suggestion
        The attribute name is the filename of the boot entry.
```
