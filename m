From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-24.11 no ordering with samba module settings
Date: Sat, 23 Nov 2024 08:13:51 +0000
Message-ID: <357829.c2495395194@nixpkgs.nixlore.dev>
In-Reply-To: <357829@nixpkgs.nixlore.dev>
References: <357829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357829#issuecomment-2495395194
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already had an issue with the global section needing to be first. It was solved with differen config snippets.

It seems there are other issues in the community around the same problem that attrsets are not ordered:
- https://github.com/nix-community/home-manager/issues/2519

Do you have a proposal how to fix this?
