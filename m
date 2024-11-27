From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discrete-scroll: 0.1.1 -> 1.2.1
Date: Wed, 27 Nov 2024 23:54:26 +0000
Message-ID: <359465.c2505015582@nixpkgs.nixlore.dev>
In-Reply-To: <359465@nixpkgs.nixlore.dev>
References: <359465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359465#issuecomment-2505015582
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `repo = finalAttrs.pname;` is discouraged in #277994, and I'm using `nixfmt` as it is the official formatter (and formatting with `nixfmt` will be mandatory soon, see https://discourse.nixos.org/t/nix-formatting-team-treewide-nixpkgs-formatting/56666).

Otherwise, I've applied all other changes from the commit.
