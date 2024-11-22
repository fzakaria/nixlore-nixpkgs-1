From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Fri, 22 Nov 2024 07:54:47 +0000
Message-ID: <358078.c2493098712@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2493098712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way I can use `nix-prefetch-url` to calculate this `cargoHash` in the update script as well?

Have a look at the `nix-update` project maybe. It should be able to work similarly.



> Semi-related: I'm also building this in a flake (the upstream repo), and when I replace the `cargoLock` with your suggestion, it has different behaviour from here in nixpkgs. Do you know why that might be? I don't believe it's because of fenix, because I get the same issue when using in-tree `rustPlatform`.

This fetcher has been added recently, do you have a recent enough nixpkgs revision ?
