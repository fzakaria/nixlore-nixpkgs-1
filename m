From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace opencflite with CoreFoundation from Swift
Date: Fri, 03 May 2024 18:03:16 +0000
Message-ID: <308342.c2093510381@nixpkgs.nixlore.dev>
In-Reply-To: <308342@nixpkgs.nixlore.dev>
References: <308342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308342#issuecomment-2093510381
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I want to say is the following:

1. CoreFoundation is packaged twice in nixpkgs when I don't see why it needs to be
2. Apple's up to date and actively maintained CF is in that Swift repo (kinda has to be since as far as I can tell Swift runtime builds on top of it), and opencflite, even the new repo, isn't getting any of those updates

Hence, my suggestion is, drop opencflite, make Swift CF build for all platforms and move it to pkgs.CoreFoundation (or lowercase, whatever).

> Can you elaborate on the need for swift-corelibs-foundation?

I mean idk, it's packaged, both packaged versions are out of date, and there's at least one package depending on opencflite. (I'm considering using it for something I'm working on, at least as an alternative dependency to GNUstep, that's why I came across this in the first place.)
