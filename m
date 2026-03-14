From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Sat, 14 Mar 2026 08:50:06 +0000
Message-ID: <297340.c4060089826@nixpkgs.nixlore.dev>
In-Reply-To: <297340@nixpkgs.nixlore.dev>
References: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340#issuecomment-4060089826
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this trying to build a deploy-rs-based flake that uses 25.11, so I don't think it's stale. Not 100% sure where the qemu-user binary is being sourced from though ..
