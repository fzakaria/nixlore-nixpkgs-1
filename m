From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo: Add cargo-wrapper for adding cargo subcommands to Cargo's environment
Date: Fri, 27 Jun 2025 16:11:41 +0000
Message-ID: <419668.c3013585184@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668#issuecomment-3013585184
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just use makeWrapper in its own derivation that exposes a wrapped cargo?

That is exactly what this does.
