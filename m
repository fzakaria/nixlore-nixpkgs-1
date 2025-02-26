From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 20:27:58 +0000
Message-ID: <385366.c2686118882@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686118882
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this happen with any other package that uses `fetchCargoVendor`?
(So most packages that use `buildRustPackage`)

E.g. you can run this to check if the `cargo-auditable` package can fetch its deps:
`nix-build -A cargo-auditable.cargoDeps.vendorStaging --check`
