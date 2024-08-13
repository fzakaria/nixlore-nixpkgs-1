From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Tue, 13 Aug 2024 08:47:19 +0000
Message-ID: <329226.c2285705218@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2285705218
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, but would that fix the package? As it is now it doesn't compile. Is it a matter of using rust nightly? Because from my reading, we shouldn't be using overlays in nixpkgs and could only rely on `rustc_bootstrap = 1;`, however that's already set and it still doesn't compile. What else could we try?
