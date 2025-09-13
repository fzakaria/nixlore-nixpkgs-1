From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Sat, 13 Sep 2025 06:12:40 +0000
Message-ID: <424861.rc2345930552@nixpkgs.nixlore.dev>
In-Reply-To: <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev> <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#discussion_r2345930552
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.md b/nixos/modules/system/boot/plymouth-tpm2-totp.md
> @@ -0,0 +1,29 @@
> [...]
> +
> +### 1. Enable modules {#module-boot-plymouth-tpm2-totp-quick-start-enable}
> +
> +```nix
> +{
> +  boot.plymouth.tpm2-totp.enable = true;
> +
> +  # Plymouth and systemd initrd/stage-2 are required:

A typo
```suggestion
  # Plymouth and systemd initrd/stage-1 are required:
```
