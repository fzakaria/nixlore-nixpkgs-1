From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: 0.14.4 -> 0.14.6
Date: Tue, 01 Jul 2025 16:42:44 +0000
Message-ID: <421475.c3024778726@nixpkgs.nixlore.dev>
In-Reply-To: <421475@nixpkgs.nixlore.dev>
References: <421475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421475#issuecomment-3024778726
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into enabling a check phase, which would be very difficult because many of the tests need network communications and other infrastructure present which are not really implementable in the nix sandbox.
