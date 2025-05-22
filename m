From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wolfram
Date: Thu, 22 May 2025 14:29:22 +0000
Message-ID: <347090.c2901450100@nixpkgs.nixlore.dev>
In-Reply-To: <347090@nixpkgs.nixlore.dev>
References: <347090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347090#issuecomment-2901450100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StrangeGirlMurph Are you saying that your university is only providing an ISO and not a `.sh` file? That's very peculiar and indeed we don't have support for this, (but it'd be nice to support it). I'd try to play with that ISO on a different Linux distribution (perhaps use distrobox) and see how is this file supposed to be used.

Once you are capable of installing ~~Mathematica~~ Wolfram from that ISO without manual interruption, this achievement could be contributed and shared in Nixpkgs.

In any case, no matter what is the Name of the package and/or attribute - Mathematica or Wolfram, your challenge is out of scope for this issue.
