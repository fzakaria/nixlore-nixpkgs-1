From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: ipa-client-automount fails with No module named 'SSSDConfig'
Date: Tue, 11 Feb 2025 17:56:24 +0000
Message-ID: <380853.c2651599273@nixpkgs.nixlore.dev>
In-Reply-To: <380853@nixpkgs.nixlore.dev>
References: <380853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380853#issuecomment-2651599273
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyways, it will never work as it modifies `/etc/sssd/sssd.conf` and `/etc/nsswitch.conf`.

Indeed.  I fixed the script anyway, in case someone finds a use for it on a non-nixos install, but I guess we'll have to do our own thing on nixos.
 
> On another note, I managed to get it working with the config of my comment above and adding to the autofs config "+auto.master". Before I had the whole config empty.

Good to know!  I feel like maybe we should start a wiki page about using freeipa on nixos, since there are a bunch of quirks like this.  Or maybe a nixos manual section?
