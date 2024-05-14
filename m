From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Tue, 14 May 2024 20:43:51 +0000
Message-ID: <296581.c2111107924@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2111107924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can someone else work on getting the generate-bootstrap-files.sh to run in a trusted environment so we can upload the results somewhere trusted?

The normal way we'd do this would be to add it to make-bootstrap-tools-cross.nix, which is built by Hydra (and which is currently under stdenv/linux, lol, so it looks like it might need some adjustment for FreeBSD)
