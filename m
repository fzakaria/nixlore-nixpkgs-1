From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 09:12:41 +0000
Message-ID: <381862.c2658690027@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658690027
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hugely in favor of having a standalone standard nix library that's maintained by the community without splitting the work between 5 or more different projects or attempts. My main question, though, reading this threat, is what the outcome of this issue is supposed to be.
Will it be a `nix stdlib` with general stability guarantees and `nixpkgs` as one of many downstreams or is the intend to just move out the `nixpkgs lib` into its own repo. If it's the latter then I don't think it well be as useful or interesting as it could be to non-nixpkgs downstream.
