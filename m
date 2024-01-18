From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support Web builds in buildFlutterApplication
Date: Thu, 18 Jan 2024 06:14:25 +0000
Message-ID: <281662.c1897867707@nixpkgs.nixlore.dev>
In-Reply-To: <281662@nixpkgs.nixlore.dev>
References: <281662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281662#issuecomment-1897867707
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about changing `flutterHostPlatform` to something like `flutterPlatform`? "hostPlatform" reminds me of Nix's hostPlatform which isn't related

Also I think in several other places in the code already it's regarded as `flutterPlatform` as well
