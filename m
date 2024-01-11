From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Thu, 11 Jan 2024 00:20:47 +0000
Message-ID: <276050.c1885972212@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1885972212
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue does seem to be due to some other change then. Who can we ask about this? The longer we wait, the trickier it will be to find what broke this.
> 
> I don't think it's related to the Nix version, as I've barely touched my macOS installation since I last used it to get hashes.
> 
> It's probably worth making an issue on the Dart SDK tracker as well, as the compiler shouldn't really be crashing like that anyway...

I'm not sure what to do about it.. I am not very good with macos.
I tried building flutter tools locally on macos(not through nix) and I encountered weird errors such as 
```
Exception: Could not find directory at /Users/flafy/flutter/bin/cache/dart-sdk/bin/resources/devtools
```
when trying to compile with `flutter.dart`.

Though not including macos not working(which I'm not sure is related to the PR), I think this PR is ready for review.
