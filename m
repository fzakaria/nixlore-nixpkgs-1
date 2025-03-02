From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beef: init at 0.43.5
Date: Sun, 02 Mar 2025 06:00:21 +0000
Message-ID: <344933.c2692575113@nixpkgs.nixlore.dev>
In-Reply-To: <344933@nixpkgs.nixlore.dev>
References: <344933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344933#issuecomment-2692575113
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually removed the `broken = stdenv.hostPlatform.isDarwin;` line and ran `nix-build -I nixpkgs=. -A beef` to check if the package could be built on my MacBook Pro (Intel), but it failed.

It might be worth simply removing `x86_64-darwin` from the supported platforms list.
