From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xone
Date: Sat, 16 Mar 2024 13:02:26 +0000
Message-ID: <295708.c2001980973@nixpkgs.nixlore.dev>
In-Reply-To: <295708@nixpkgs.nixlore.dev>
References: <295708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295708#issuecomment-2001980973
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can anyone bump the xone version then?
> 
> IDK how the versioning should be. There is no new official release since Jun 20, 2022.

You can use the master branch and set the sha256 value. The Version number is then the date of the commit you use. an example how this work ist here:
https://github.com/Svenum/NixOS-Config/blob/master/custom-nixpkgs/plasma-applet-quickshutdown/derivation.nix
