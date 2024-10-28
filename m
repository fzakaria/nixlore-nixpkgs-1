From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: improve lpeg patch for darwin
Date: Mon, 28 Oct 2024 14:30:41 +0000
Message-ID: <351423.r2399274928@nixpkgs.nixlore.dev>
In-Reply-To: <351423@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423#pullrequestreview-2399274928
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it's not an urgent patch (the overlay for darwin can stay broken for ~2 weeks with no issue) so I would target staging (even if it's small derivations, the eval time is apparently an issue for hydra) if there was not the format commit (merging a reformat on staging will just create merge conflicts later).

Maybe ask on https://matrix.to/#/#staging:nixos.org what's  the best. We are close to a release so I expect hydra to be loaded.

Reviewed-by: teto <teto@users.noreply.github.com>
