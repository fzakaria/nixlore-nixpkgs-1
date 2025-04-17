From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: creates separate vendor directory per hostPlatform
Date: Thu, 17 Apr 2025 19:54:09 +0000
Message-ID: <399518.c2813884099@nixpkgs.nixlore.dev>
In-Reply-To: <399518@nixpkgs.nixlore.dev>
References: <399518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399518#issuecomment-2813884099
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think as a quick fix we could use `pkgsBuildBuild.*` for the second part:

https://github.com/NixOS/nixpkgs/blob/e9990fa464f543173c66c08bf2e1465f6537a4e4/pkgs/build-support/rust/fetch-cargo-vendor.nix#L92-L103
