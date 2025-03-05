From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 05 Mar 2025 14:44:10 +0000
Message-ID: <384691.c2701148733@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2701148733
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @felixsinger Do you happen to know why the vet script is unhappy with the move of the package to `/pkgs/by-name/`? The code seems straightforward enough, but …

I also tried to move mumble into the by-name structure (see #378121), but one Nix module may only contain the definition for one package, as I understand it. However, that's out of scope here. Let's not overload this pull request.
