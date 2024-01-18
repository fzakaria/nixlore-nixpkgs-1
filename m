From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support Web builds in buildFlutterApplication
Date: Thu, 18 Jan 2024 22:16:18 +0000
Message-ID: <281662.c1899307605@nixpkgs.nixlore.dev>
In-Reply-To: <281662@nixpkgs.nixlore.dev>
References: <281662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281662#issuecomment-1899307605
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about changing `flutterHostPlatform` to something like `flutterPlatform`? "hostPlatform" reminds me of Nix's hostPlatform which isn't related
> 
> Also I think in several other places in the code already it's regarded as `flutterPlatform` as well

`flutterPlatform` is a little ambiguous, though. Is is the build or runtime platform? The wrapper uses `supportedTargetFlutterPlatforms`, so what about `targetFlutterPlatform`?
