From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: split xess derivation into a separate package
Date: Wed, 07 May 2025 23:47:54 +0000
Message-ID: <404923.c2860836635@nixpkgs.nixlore.dev>
In-Reply-To: <404923@nixpkgs.nixlore.dev>
References: <404923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404923#issuecomment-2860836635
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that's not possible under the `by-name` conventions without adding calls to `callPackage` in `all-packages.nix`.
