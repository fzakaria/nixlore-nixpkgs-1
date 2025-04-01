From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 12:25:42 +0000
Message-ID: <395147.c2769190334@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769190334
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'd refactor this into two scripts - nix-fetch-git or whatever for the actual fetching, and then a second wrapper that just does the store path munging. That way tools can depend on the former, and the latter can depend on Nix.
