From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Sun, 14 Jan 2024 13:15:42 +0000
Message-ID: <280767.c1890950194@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1890950194
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely it's preferable to have the modules available as proper Nix packages. OTOH, I see bash and node as pretty reasonable components of a node build environment – and they are installed anyway, so it's just a few more links.

What do you think about the project support? Those deps stem from NodeRED itself.
