From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update package: streamdeck-ui 3.0.1 -> 4.1.2
Date: Mon, 27 May 2024 04:06:19 +0000
Message-ID: <311673.c2132602715@nixpkgs.nixlore.dev>
In-Reply-To: <311673@nixpkgs.nixlore.dev>
References: <311673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311673#issuecomment-2132602715
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick try using an overlay:

* https://github.com/coreyoconnor/nix_configs/blob/main/defaults/nixpkgs-config/overlays/streamdeck.nix

As far as I can tell everything works. Tho the brightness was reset to 0 when I migrated the config. I don't think that's a packaging problem tho.

The tests mostly passed. Except those that relied on `qtdo`. Which is not packaged. Is there a way to only run some python tests? Disabled all tests in that overlay.
