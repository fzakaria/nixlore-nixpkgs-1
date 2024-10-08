From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Tue, 08 Oct 2024 10:39:01 +0000
Message-ID: <326623.c2399488947@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2399488947
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JarvisCraft  I've just pushed out a `releaseprep/v24` branch to codeberg.org.  That contains your latest fixes.  That's a development branch and it may be rebased and reorganised slightly before being merged to `master`.  I don't think the current set of changes since `v23` will need any rearranging (I try to avoid it if I can), but I can't guarantee it currently.

@dsommers, thanks! I am fine waiting for the tagged `v24` or using manual patches until it is released, so there is no hurry here.

~~The only thing I would like to see upstream before the PR is merged is the proposed `[PATCH] Configurable installation directories` (from the mailing list) just to make sure that the same patch here can be just dropped once `v24` is out.~~

UPD: oh, I see the commit now in `releaseprep/v24` (I was falsely looking on `master` barnch). Thanks!
