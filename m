From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Does not create boot entry for UEFI update
Date: Sat, 07 Jun 2025 04:57:17 +0000
Message-ID: <413672.c2951727668@nixpkgs.nixlore.dev>
In-Reply-To: <413672@nixpkgs.nixlore.dev>
References: <413672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413672#issuecomment-2951727668
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> > sudo ls -R /boot | grep fwupdx64
> ```
> 
> Does not find anything


From my travels with troubleshooting fwupdmgr lately I've seen some times when `fwupdx64.efi` goes away (maybe after a `nixos-rebuild switch`.) Regardless, I believe it's always put in place after running `fwupdmgr update` and confirming that you want to install an update.
