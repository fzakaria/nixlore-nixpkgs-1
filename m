From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: switch to apple-sdk_11
Date: Tue, 05 Nov 2024 14:12:16 +0000
Message-ID: <352923.c2457285193@nixpkgs.nixlore.dev>
In-Reply-To: <352923@nixpkgs.nixlore.dev>
References: <352923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352923#issuecomment-2457285193
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage looks like a recent bump in master has conversation also about staging maybe just breaking it #351966 See also #353600
> 
> Indeed, but people seem to say that it is now fixed. It actually builds fine on `master`. However, it seems to be failing on this branch...

This branch doesn't touch that derivation and I can replicate the failure on master. It's a separate bug from the one fixed and is currently failing on hydra https://hydra.nixos.org/build/277173056
