From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Mon, 24 Jun 2024 18:19:58 +0000
Message-ID: <319153.c2187151572@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2187151572
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I made some changes to the lib.systems.examples parsing logic so it accepts the system as a triple rather than a quadruple, this was already the case for WASI, just had to modify a conditional to also work for WASI-less WASM. I also added a test for buildRustCrate, let me know if there's anything else that's blocking this PR from being merged.
