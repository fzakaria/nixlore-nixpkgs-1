From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNuGetDeps: support loading JSON lockfiles
Date: Thu, 05 Dec 2024 20:02:32 +0000
Message-ID: <362182.c2521284995@nixpkgs.nixlore.dev>
In-Reply-To: <362182@nixpkgs.nixlore.dev>
References: <362182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362182#issuecomment-2521284995
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good base to start building upon, however I wouldn't merge this as a PR on its own as there's no easy way to convert a nix-based lockfile to TOML or JSON.

Would it be okay if I based myself on this to build the full JSON-based lockfile system?
