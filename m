From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 03 Jun 2025 00:33:44 +0000
Message-ID: <381789.c2932982211@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2932982211
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm feeling rather strongly that this should not have been merged for the reason's outlined in https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2912828897.

The module only needs to provide a great config interface to postfix, and right now it is years behind on what I would consider current standards. Merging this increases the maintenance burden further.

Stacking up opinionated configuration on top of the module is something that can live in a downstream project. The NixOS module should simply provide the interface to make it possible to implement this downstream.

Finally, I'm annoyed that the discussion apparently could not be completed before a merge and backport happened. Hiding behind the number of approvals from people who have no contributions to Postfix in nixpkgs and don't maintain it is just the icing on the cake.
