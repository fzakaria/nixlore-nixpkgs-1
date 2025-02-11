From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: init at 0.4.5
Date: Tue, 11 Feb 2025 16:38:40 +0000
Message-ID: <368568.c2651375235@nixpkgs.nixlore.dev>
In-Reply-To: <368568@nixpkgs.nixlore.dev>
References: <368568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368568#issuecomment-2651375235
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review yields the following warning.
```
evaluation warning: rustPlatform.fetchCargoTarball is deprecated in favor of rustPlatform.fetchCargoVendor.
                    If you are using buildRustPackage, try setting useFetchCargoVendor = true and regenerating cargoHash.
                    See the 25.05 release notes for more information.
```

Getting the vendored sources is broken with current master. If the vendored sources are in the local nix store, the build for x86_64-linux and aarch64-darwin works.

When changing the hashing, please also bump to the latest version 0.4.7.
