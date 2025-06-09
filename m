From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Does not create boot entry for UEFI update
Date: Mon, 09 Jun 2025 13:36:33 +0000
Message-ID: <413672.c2955819344@nixpkgs.nixlore.dev>
In-Reply-To: <413672@nixpkgs.nixlore.dev>
References: <413672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413672#issuecomment-2955819344
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > > sudo ls -R /boot | grep fwupdx64
> > ```
> >   
> > Does not find anything
> 
> From my travels with troubleshooting fwupdmgr lately I've seen some times when `fwupdx64.efi` goes away (maybe after a `nixos-rebuild switch`.) Regardless, I believe it's always put in place after running `fwupdmgr update` and confirming that you want to install an update.

@jbiel 

Clarify: does not find anything after `fwupdmgr update` additionally. Running `sudo ls -R /boot | grep fwupdx64` does not find anything before or after.

The command run is *NOT* `fwupdmgr update`, it is `sudo fwupdtool install-blob abobios.bin [id]`. However, running `update` after does nothing.
