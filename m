From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Fri, 23 Aug 2024 01:55:46 +0000
Message-ID: <325857.c2306034970@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2306034970
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just had a successful build under `nixpkgs-review` by building ryujinx on its own.  Typically when I'm running nixpkgs-review it's on dotnet infrastructure stuff, and the system is under heavy load for the entire time ryujinx is building.

It's possible that this hasn't been seen upstream because it's unusual for developers to be running tests under the kind of load that you see when building a bunch of things concurrently with nix.

I guess my next step might be to see if I can reproduce it in a dev shell with artificial load.
