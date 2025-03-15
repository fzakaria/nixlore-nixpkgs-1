From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: simplify toolchain selection"
Date: Sat, 15 Mar 2025 14:29:10 +0000
Message-ID: <389485.c2726632042@nixpkgs.nixlore.dev>
In-Reply-To: <389485@nixpkgs.nixlore.dev>
References: <389485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389485#issuecomment-2726632042
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is cursed. Using `rust-bindgen-unwrapped` the build continues, but the unwrapped bindgen breaks the configfile build.
