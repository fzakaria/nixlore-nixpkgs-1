From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.101.0 -> 0.102.0
Date: Sat, 08 Feb 2025 21:22:25 +0000
Message-ID: <379627.c2645946581@nixpkgs.nixlore.dev>
In-Reply-To: <379627@nixpkgs.nixlore.dev>
References: <379627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379627#issuecomment-2645946581
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also warrants an update of the formats plugin:

``` console
$ nix build -f. nushellPlugins.formats
error: hash mismatch in fixed-output derivation '/nix/store/j38j51h00hb61ldv5w20qp6hxmzxa1p9-nushell_plugin_formats-0.102.0-vendor-staging.drv':
         specified: sha256-88qcDlIukhpaUJ1vl1v8KMzj4XaYvATxlU+BOMZu6tk=
            got:    sha256-3cmNlCTawMUpr6kSyT/YZzC717FoXkF0uTeE/D8BSFM=
error: 1 dependencies of derivation '/nix/store/189vgm88k3vyq9a8kmr9h47a0h81l450-nushell_plugin_formats-0.102.0-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d9xs22vzydkx37x66vrw22gd9562ydva-nushell_plugin_formats-0.102.0.drv' failed to build
```
