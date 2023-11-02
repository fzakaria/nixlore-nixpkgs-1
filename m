From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] tzdata: copy leap-seconds.list to derivation output; hare: patch tzdata's hardcoded paths
Date: Thu, 02 Nov 2023 13:35:23 +0000
Message-ID: <264922.c1790742056@nixpkgs.nixlore.dev>
In-Reply-To: <264922@nixpkgs.nixlore.dev>
References: <264922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264922#issuecomment-1790742056
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`ofborg-eval`](https://gist.githubusercontent.com/GrahamcOfBorg/6af0fd2dd0c3dffab197069b26631f89/raw/9b1453e7b199372b475739a27fcdfce310ab50bd/ofborg-eval-lib-tests) reports the following errors:

> error: 1 dependencies of derivation '/nix/store/cx0v7fvlp4lfp47g7vgzjbpxia302g3f-nix-2.17.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/imwqkmwjnpj8haxfmi1swlwi0l75wv3f-nix-2.18.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1cd9dxflng7n89vz2zb9xy9xpi4ypq8p-lib-path-tests.drv' failed to build
error: 2 dependencies of derivation '/nix/store/0gngv85cd440dwa9mhq77nvfq74ly6gi-nixpkgs-lib-tests-nix-2.17.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z3rjx50n5yfbysqaldvfbp7q3swi8faj-nixpkgs-lib-tests-nix-2.18.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2b31380a0nij6mjs0g41sm6vbkx677y5-nixpkgs-lib-tests-nix-2.3.16.drv' failed to build
error: 3 dependencies of derivation '/nix/store/k3x1n2x1yy71z5kh1b3q6ak45iqjd4dk-nixpkgs-lib-tests.drv' failed to build

However, I do not see how the [addition of the leap-seconds.list file](https://github.com/NixOS/nixpkgs/pull/264922/files#diff-c9ae9a410f9eec99aa5e223364eeae5fede84eb2cf060f83794412d1b8a3bd51R62) would be able to cause them.
