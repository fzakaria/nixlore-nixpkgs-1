From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sun, 19 Oct 2025 05:20:52 +0000
Message-ID: <271387.c3419226642@nixpkgs.nixlore.dev>
In-Reply-To: <271387@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#issuecomment-3419226642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Python 2
> 
> Is this automatically done because the wrapper are shared or required extra codes changes? If it is the latter I am inclined to not add it to stronger underline the EOL status of python 2.

@SuperSandro2000 It is because `python-packages-base.nix` is shared between `python2Packages` and `python3Packages`. I have to change both `mk-python-derivation.nix` to avoid syntax error.
