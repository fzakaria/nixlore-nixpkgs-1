From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Sat, 20 Jul 2024 08:31:44 +0000
Message-ID: <328295.c2241044617@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#issuecomment-2241044617
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ran fine on nixos, but for some reason i get this error on macos:

```
...
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
error: hash mismatch in fixed-output derivation '/nix/store/57ldd54hk873ydf9llh4vrc5aa58xbqj-source.drv':
         specified: sha256-kfJlfwMu7PCnSLefSa3JEDkwEFCHKhVuST0YIdL+6ps=
            got:    sha256-vQNXNA3jO7lBDbNI39CoLhlQQdpNt+N4KwBY0pT/CwU=
error: 1 dependencies of derivation '/nix/store/1x6fbrpw01mc440apgv3rgwxg0z028bq-turbo-unwrapped-2.0.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dncp1vsyxifq2q1bkpj9x60qs4n1mjv9-turbo-2.0.7.drv' failed to build
```
