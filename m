From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.uvloop: patch for broken tests
Date: Sat, 26 Apr 2025 12:04:58 +0000
Message-ID: <398352.c2832066776@nixpkgs.nixlore.dev>
In-Reply-To: <398352@nixpkgs.nixlore.dev>
References: <398352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398352#issuecomment-2832066776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test, but maybe one of the following two will already fix it for 3.13?

- https://github.com/MagicStack/uvloop/commit/56807922f847ddac231a53d5b03eef70092b987c
- https://github.com/MagicStack/uvloop/commit/96b7ed31afaf02800d779a395591da6a2c8c50e1
