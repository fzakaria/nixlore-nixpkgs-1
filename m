From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: set strictDeps and dontConfigure by default
Date: Tue, 28 Jan 2025 10:46:49 +0000
Message-ID: <377164.r2577836637@nixpkgs.nixlore.dev>
In-Reply-To: <377164@nixpkgs.nixlore.dev>
References: <377164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377164#pullrequestreview-2577836637
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This could technically break FODs that are currently modifying Cargo.lock in configurePhase, but it seems unlikely that those actually exist, and this does make much more sense.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
