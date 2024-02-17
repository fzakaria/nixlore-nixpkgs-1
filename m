From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] wasm-tools: 1.0.60 -> 1.200.0
Date: Sat, 17 Feb 2024 16:11:55 +0000
Message-ID: <289518.c1950245958@nixpkgs.nixlore.dev>
In-Reply-To: <289518@nixpkgs.nixlore.dev>
References: <289518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289518#issuecomment-1950245958
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, let's close this one for now then. They are working upstream in improving the release process (https://github.com/bytecodealliance/wasm-tools/commit/14adc2861738e7f444a54e58f12c7bf16425a12c). As part of that work, some crates got their `version` in `Cargo.toml` removed.

I think we can close this one in the meantime. I now really wonder about why this is then working on the master branch. Don't have the time to check right now.
