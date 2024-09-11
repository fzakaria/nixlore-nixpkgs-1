From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.linux-builder
Date: Wed, 11 Sep 2024 03:47:44 +0000
Message-ID: <341101.c2342562109@nixpkgs.nixlore.dev>
In-Reply-To: <341101@nixpkgs.nixlore.dev>
References: <341101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341101#issuecomment-2342562109
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Just looking at the blame for https://github.com/NixOS/nixpkgs/blame/b9e2dff0edb1bc500b2cb135da9f04ce128a9a27/nixos/modules/profiles/macos-builder.nix#L161 -- several lines changed yesterday that I thought may be relevant. Apparently not -- my apologies.
