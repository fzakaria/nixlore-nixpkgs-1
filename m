From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: always add efi entry if possible
Date: Wed, 21 May 2025 11:30:22 +0000
Message-ID: <408763.rc2100042796@nixpkgs.nixlore.dev>
In-Reply-To: <408763.patch.58ba7cc050ca@nixpkgs.nixlore.dev>
References: <408763@nixpkgs.nixlore.dev> <408763.patch.58ba7cc050ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408763#discussion_r2100042796
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -357,28 +359,25 @@ def main():
>              print('warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable.\n  This may render the system unbootable.')

```suggestion
            print('warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable is also false.\n  This may render the system unbootable.')
```
