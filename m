From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix macOS sandbox escape via builtin builders
Date: Wed, 30 Oct 2024 20:56:28 +0000
Message-ID: <352455.c2448363598@nixpkgs.nixlore.dev>
In-Reply-To: <352455@nixpkgs.nixlore.dev>
References: <352455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352455#issuecomment-2448363598
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve queued evaluations for `nixpkgs:trunk` and `nixpkgs:nixpkgs-24.05-darwin`. Won’t do the NixOS jobsets in the absence of indications that this matters on Linux at all (though since those jobsets still build for Linux we can still update the fallback paths when they build).
