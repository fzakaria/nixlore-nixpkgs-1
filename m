From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:35:24 +0000
Message-ID: <335579.c2296868955@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2296868955
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another potential reason to require a `series` file is that not every patch will necessarily have a full header, and ones that are imported from upstream will likely have the headers from the upstream commits without a Nixpkgs‐specific rationale. Ensuring we always have a file where we can attach comments to patches would encourage best practices.
