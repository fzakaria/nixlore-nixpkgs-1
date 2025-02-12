From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nix, boehmgc}: fix build on OpenBSD
Date: Wed, 12 Feb 2025 23:04:00 +0000
Message-ID: <381569.c2655033985@nixpkgs.nixlore.dev>
In-Reply-To: <381569@nixpkgs.nixlore.dev>
References: <381569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381569#issuecomment-2655033985
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good re Boehm GC.

For Nix, I think Nixpkgs is just making a patch that newer versions of Nix no longer needed, but I guess it's harmless? Removing when it is used is an orthogonal change.
