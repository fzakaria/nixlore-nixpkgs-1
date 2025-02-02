From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release 24.11] teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Sun, 02 Feb 2025 20:58:13 +0000
Message-ID: <378929.c2629552404@nixpkgs.nixlore.dev>
In-Reply-To: <378929@nixpkgs.nixlore.dev>
References: <378929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378929#issuecomment-2629552404
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the failing cherry-pick check which wants to draw attention:
Because #377534 did not receive a backport, I needed to readd the override for `wasm-bindgen` to change it to the correct version.
