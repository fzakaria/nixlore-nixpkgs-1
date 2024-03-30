From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.11.1 -> 0.11.2
Date: Sat, 30 Mar 2024 17:28:18 +0000
Message-ID: <300279.c2028336525@nixpkgs.nixlore.dev>
In-Reply-To: <300279@nixpkgs.nixlore.dev>
References: <300279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300279#issuecomment-2028336525
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with the following error...
```
❯ nix build .#tinymist
error: builder for '/nix/store/hdk5crswdwk3qw10m58gm77cgvdg85b3-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/4ggdwd0rk0yqp6lzrk5101v7d40kx4js-cargo-vendor-dir/typst-syntax-0.11.0/2k92nkhkr4d1f7wx9ldbbxq1dwnydf80-typst-syntax-0.11.0': Permission denied
       For full logs, run 'nix log /nix/store/hdk5crswdwk3qw10m58gm77cgvdg85b3-cargo-vendor-dir.drv'.
error: 1 dependencies of derivation '/nix/store/xq5a5b1v41xl4vlykkv32cmrhhyhcqm6-tinymist-0.11.2.drv' failed to build
```
Edit:
CI seems to be happy...
