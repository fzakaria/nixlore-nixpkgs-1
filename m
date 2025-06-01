From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spsdk-mcu-link: 0.6.0 -> 0.6.4
Date: Sun, 01 Jun 2025 08:53:12 +0000
Message-ID: <412821.c2926843782@nixpkgs.nixlore.dev>
In-Reply-To: <412821@nixpkgs.nixlore.dev>
References: <412821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412821#issuecomment-2926843782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package cannot be imported as the `wasmtime` dependency is not available in `nixpkgs`.
This is not a regression.
