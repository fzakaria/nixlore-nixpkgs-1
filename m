From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.PortMidi: more generic fix for ALSA plugin load path issue
Date: Wed, 24 Jan 2024 20:05:25 +0000
Message-ID: <279041.c1908833448@nixpkgs.nixlore.dev>
In-Reply-To: <279041@nixpkgs.nixlore.dev>
References: <279041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279041#issuecomment-1908833448
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking at this because this is Haskell related, but this is outside my comfort zone.

@zeuner can you maybe add a few lines here or to the commit message what this wrapper is for and how it is solving your problem. My expectation is, that if we put this new attribute undocumented into nixpkgs you might be the only user.

I also would kindly request the alsa lib maintainer @L-as for their opinion.
