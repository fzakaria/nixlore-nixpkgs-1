From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] nixos/systemd-networkd: add PREF64 related options
Date: Sat, 27 Jul 2024 18:58:50 +0000
Message-ID: <327190.c2254228109@nixpkgs.nixlore.dev>
In-Reply-To: <327190@nixpkgs.nixlore.dev>
References: <327190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327190#issuecomment-2254228109
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So the options are not compatible to the master branch.
> 
> Is the compatibility the same as the rest of the 24.05 networkd options are with master? I thought the old structure was made into warnings on master, not incompatible.

It should be compatible. I did not test it. When backporting, the question was if I use the code as it is and add the function `mkSubsectionType` from master or if I change to code to make it fit into the old structure.
