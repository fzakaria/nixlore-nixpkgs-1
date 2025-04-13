From: "VerTiGoEtrex" <VerTiGoEtrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shh: init at 2025.4.12
Date: Sun, 13 Apr 2025 02:31:16 +0000
Message-ID: <396491.c2799556574@nixpkgs.nixlore.dev>
In-Reply-To: <396491@nixpkgs.nixlore.dev>
References: <396491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396491#issuecomment-2799556574
X-GitHub-Login: VerTiGoEtrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>Perhaps I'm missing something obvious, but how would you use this with nixos?

It looks like shh wants to write a fragment to the `.service` bring profiled, but if that's defined in nix, that unit definition will be in the nix store. It's read-only.</strike>

> edit: nevermind. The profiling writes an override to `/run/systemd`.

If we can get this working, it'll be huge. I'd love to see `shh` applied to a bunch of nix systemd services.
