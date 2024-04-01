From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jishaku: patch hardcoded /bin/bash default to /bin/sh
Date: Mon, 01 Apr 2024 12:22:36 +0000
Message-ID: <298617.c2029676128@nixpkgs.nixlore.dev>
In-Reply-To: <298617@nixpkgs.nixlore.dev>
References: <298617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298617#issuecomment-2029676128
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > good question, I'm using /bin/sh because it points to the current bash derivation but I'm also not opposed to your solution.
> 
> that is only on nixos. on darwin or other linux platforms /bin/sh does not point to nix bash or bash at all.

ah okay! In that case I'll use your suggestion, thank u
