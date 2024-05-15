From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 15 May 2024 13:42:57 +0000
Message-ID: <290715.c2112577712@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2112577712
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes — you've understood correctly. If the artifacts we create can be compatible with upstream tooling with no ongoing cost, it is worth thinking now.

One use case is development (I typically use nix only for language tools, not dependencies, but here the dependencies are provided as an optimization). Another is to run custom pnpm utilities in CI (though I'm sure there's a straightforward way to do so with the current code).
