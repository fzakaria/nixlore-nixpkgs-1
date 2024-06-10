From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:25:37 +0000
Message-ID: <318306.r2107222850@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#pullrequestreview-2107222850
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, on a second (more thorough) readthrough, I've got more stuff to add to this; as payment for being a PITA though I'm happy to also add myself to the maintainers list on this one :)

Apologies, just want to make sure it's got decent consistency with the upstream stuff, primarily for the sake of it being an easy transition for people coming from something like Ubuntu where the naming is all just `alloy`, not `grafana-alloy`.

Once these are addressed (even if they're dismissed), I'm happy for this to go through one more build-test cycle and then look to get it merged. I'll deploy it to my own machines later today if I can, but without binary cache it'll be a tad painful lol
