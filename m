From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 01:12:46 +0000
Message-ID: <401281.r2789073320@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#pullrequestreview-2789073320
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't looked at these hooks before but this certainly looks like it'll work. I suppose we can assume that `$NIX_BUILD_TOP` will never contain a path that has a `"` embedded in it?

Reviewed-by: lilyball <lilyball@users.noreply.github.com>
