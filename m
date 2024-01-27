From: "mcdope" <mcdope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_usb, nixos/pam-usb: drop
Date: Sat, 27 Jan 2024 11:26:46 +0000
Message-ID: <264369.c1913124266@nixpkgs.nixlore.dev>
In-Reply-To: <264369@nixpkgs.nixlore.dev>
References: <264369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264369#issuecomment-1913124266
X-GitHub-Login: mcdope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Out of curiosity / maybe even for my issue tracker: what would you say needs to be done upstream (considering my fork as upstream) to keep this in / get it back in? Could you give me a summary or like that?
> 
> [...] i.e. a QEMU VM test scenario with an emulation of the USB key [...]

You mean like documented here -> https://nixos.wiki/wiki/NixOS_Testing_library I assume? That should easily be doable, since I already have test scripts incl. setting up a fake stick etc. 

I will add the qemu based test to my issues. 

However, I won't be able to take over maintenance of the package here myself. I'm sure if there is real interest for it some users will step up, like for Arch.
