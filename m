From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Wed, 25 Jun 2025 15:28:51 +0000
Message-ID: <419870.c3005206986@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3005206986
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this PR because my system failed to build after `nix flake update` but I was upgrading from ee930f9755f58096ac6e8ca94a1887e0534e2d81 to the latest commit.

What I find weird is that all libxml2 upgrades happened before that commit:
879284d2fcc74e3fcca27ad7abc56b88ca8e9c06
2c5c02846e7591d1ceae61e4019237a919b1fca0
ed49431a6860961d7d536df172f27c61d3d50dd8

Is it possible that there is some other underlying reason for the build failure?
