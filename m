From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell `shellFor`: native libraries are no longer found
Date: Wed, 21 Aug 2024 15:07:30 +0000
Message-ID: <335387.c2302305917@nixpkgs.nixlore.dev>
In-Reply-To: <335387@nixpkgs.nixlore.dev>
References: <335387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335387#issuecomment-2302305917
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why wouldn't that be a clean solution? The C compiler is part of `stdenv`, so we need to make sure the environment also uses the default `stdenv` that actually has one.
