From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-langservers-extracted:_avoid_vscodium_ru?= =?utf-8?q?ntime_dependencies_by_=E2=80=A6?=
Date: Wed, 17 Jul 2024 08:56:19 +0000
Message-ID: <326571.c2232790258@nixpkgs.nixlore.dev>
In-Reply-To: <326571@nixpkgs.nixlore.dev>
References: <326571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326571#issuecomment-2232790258
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 326571"`. This fails on `aarch64-darwin`:
```
last 10 log lines:
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > calling 'preConfigure' function hook '_multioutConfig'
       > no configure script, doing nothing
       > Running phase: buildPhase
       > babel:
       >   ../Contents/Resources/app/extensions/css-language-features/server/dist/node does not exist
```
