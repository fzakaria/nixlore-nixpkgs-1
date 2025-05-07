From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.11.1 -> 3.12.2
Date: Wed, 07 May 2025 20:06:03 +0000
Message-ID: <404097.c2860194618@nixpkgs.nixlore.dev>
In-Reply-To: <404097@nixpkgs.nixlore.dev>
References: <404097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404097#issuecomment-2860194618
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twhitehead when I run `nix run nixpkgs#nixpkgs-review -- pr 404097 --package ovito`, I am dropped into a shell with ovito on my PATH. Is there a chance you're on an old version of nixpkgs-review? Could you try with the nixpkgs-review off $HEAD of master nixpkgs? And is `ovito` getting built at all? (cd /nix/store && fd ovito would probably work for checking)
