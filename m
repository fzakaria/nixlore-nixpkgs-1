From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: 1.32.3 -> 1.33.0
Date: Wed, 15 Jan 2025 21:37:26 +0000
Message-ID: <374003.c2593989311@nixpkgs.nixlore.dev>
In-Reply-To: <374003@nixpkgs.nixlore.dev>
References: <374003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374003#issuecomment-2593989311
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue (nix path in deps derivation), fixed it, added a test for it. :)
