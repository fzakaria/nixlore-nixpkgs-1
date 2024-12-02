From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 11:46:57 +0000
Message-ID: <358078.c2511317102@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2511317102
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this be because the package with cargoHash is nested within the let ... in block? It sounds like nix-update doesn't account for derivations in those.

Probably. The only workaround I could think of is to move out the rust part into its separate file
