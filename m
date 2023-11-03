From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc.libgcc: compare host and target platforms, rather than their triples
Date: Fri, 03 Nov 2023 17:32:47 +0000
Message-ID: <264976.c1792859623@nixpkgs.nixlore.dev>
In-Reply-To: <264976@nixpkgs.nixlore.dev>
References: <264976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264976#issuecomment-1792859623
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this should fix https://github.com/NixOS/nixpkgs/issues/263040, except you missed a comparison, `libgcc.nix` does another config check in `preFixupLibGccPhase` that needs to be updated.
