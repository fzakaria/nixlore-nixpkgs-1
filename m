From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.5.2 -> 4.5.2-unstable-2025-07-03
Date: Mon, 21 Jul 2025 11:59:01 +0000
Message-ID: <422159.c3096443778@nixpkgs.nixlore.dev>
In-Reply-To: <422159@nixpkgs.nixlore.dev>
References: <422159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422159#issuecomment-3096443778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to ask how

Don't worry about it :).

> Should i do that with an issue ?

Yes,

> Does 4.5.2-unstable-2025-07-03 means anything upstream?

It narrows down the version to a certain set of commits, but you can be more accurate by taking the revision used in the Nixpkgs source:

https://github.com/NixOS/nixpkgs/blob/95f050bee21aec3c6fe517e8baf79b304e63eb8f/pkgs/applications/audio/musescore/default.nix#L41-L46

More importantly, I'd try to update first to their latest Git revision, and make sure the issue still exists. If it is not, although it could be tedious for us, we can update the revision we use in Nixpkgs.
