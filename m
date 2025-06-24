From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo: Add cargo-wrapper for adding cargo subcommands to Cargo's environment
Date: Tue, 24 Jun 2025 20:07:51 +0000
Message-ID: <419668.c3001723019@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668#issuecomment-3001723019
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is of course what is done now. But I like wrapping things up so they don't leak outside of what they are used by. There isn't really a point for the subcomands to be used outside of `cargo <blank>`.
