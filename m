From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: 1.4.122 -> 1.4.165
Date: Wed, 02 Apr 2025 09:21:54 +0000
Message-ID: <393682.c2771959854@nixpkgs.nixlore.dev>
In-Reply-To: <393682@nixpkgs.nixlore.dev>
References: <393682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393682#issuecomment-2771959854
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got time to get back to this and I found that this PR is indeed incomplete.

I will create a new [PR](https://github.com/NixOS/nixpkgs/pull/395430) that updates fabric to 167. New version requires disabling checkPhase to build because between 122 and 165 fabric introduced some go tests that don't work in the nix sandbox.
