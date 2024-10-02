From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencodetools: fix build
Date: Wed, 02 Oct 2024 13:02:05 +0000
Message-ID: <345860.c2388590878@nixpkgs.nixlore.dev>
In-Reply-To: <345860@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860#issuecomment-2388590878
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       … while evaluating attribute 'nativeBuildInputs' of derivation 'bencodetools-unstable-2022-05-11'

       … while evaluating derivation 'python3-3.12.5-env'

       … while calling 'requiredPythonModules'

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-distutils-72.1.0'

       error: Package ‘python3.12-jaraco-path-3.7.1’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-x86-44911362/pkgs/development/python-modules/jaraco-path/default.nix:30 is marked as broken, refusing to evaluate.
```

Welp, RIP Darwin >\~>".
