From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Tue, 20 May 2025 15:27:06 +0000
Message-ID: <408387.rc2098274335@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2098274335
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -47,6 +50,29 @@ in
>    options.boot.loader.limine = {
>      enable = lib.mkEnableOption "the Limine Bootloader";
>  
> +    enableSecureBoot = lib.mkEnableOption null // {

As I understand, enableSecureBoot option assumes that there's already a key created by sbctl? 

Perhaps we should add the command and example in this option description.
