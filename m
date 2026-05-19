From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 19 May 2026 23:46:11 +0000
Message-ID: <355116.c4493135543@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-4493135543
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aancel , if we'd ever want to make the transition to building Slicer from source for packaging, I've started this:

- https://github.com/Slicer/Slicer/pull/9101

Still a long ways to fully using only the nixpkgs cache, but it does super build and run via the nix dev-shell .
