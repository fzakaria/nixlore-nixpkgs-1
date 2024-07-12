From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix build and mark as unbroken on darwin
Date: Fri, 12 Jul 2024 18:19:13 +0000
Message-ID: <326588.r2175496449@nixpkgs.nixlore.dev>
In-Reply-To: <326588@nixpkgs.nixlore.dev>
References: <326588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326588#pullrequestreview-2175496449
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

cc @risicle https://github.com/NixOS/nixpkgs/issues/318674

For context: Swift builds and uses its own Clang(!) which I guess doesn’t like this flag? Not sure if there’s a “better” resolution here.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
