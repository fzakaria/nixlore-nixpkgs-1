From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 17:10:03 +0000
Message-ID: <326261.c2241223818@nixpkgs.nixlore.dev>
In-Reply-To: <326261@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#issuecomment-2241223818
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove `meta.platforms`, it is already set in the `buildGoModule` anyway (https://github.com/hmajid2301/nixpkgs/blob/874805a6058044be383962469d51f2a50059bc5d/pkgs/build-support/go/module.nix#L314)
