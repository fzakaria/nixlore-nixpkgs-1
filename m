From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 25 Aug 2025 06:57:53 +0000
Message-ID: <413255.c3219066213@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3219066213
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy Are you planning to provide actionable feedback as you announced on July 14? If other priorities are getting in the way, could you withdraw your "requested changes" note so as not to discourage others from taking a look?

The feature is confirmed working by several people above and functionally ready to be merged. The 64k page size issue your observed is a general limitation of upstream FEX and hence already present in the existing nixpkgs derivation. Perhaps someone more versed with nix could make the derivation code a bit nicer, but I don't see anything bad enough here that would warrant blocking the PR over.
