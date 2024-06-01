From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove the revCount attribute from the generated flake registry
Date: Sat, 01 Jun 2024 01:28:38 +0000
Message-ID: <316225.r2091912643@nixpkgs.nixlore.dev>
In-Reply-To: <316225@nixpkgs.nixlore.dev>
References: <316225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316225#pullrequestreview-2091912643
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow yeah. so i think that there is actually revCount from the forge ones, in principle that's supposed to be the case at least, i think. but i also agree this is utterly useless in a flake registry entry on disk. it is honestly news to me that this is winding up in the json file at all though?

I'm going to go look at this a bit harder but I generally like this change.
