From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Mon, 17 Jun 2024 16:46:30 +0000
Message-ID: <313005.c2173878993@nixpkgs.nixlore.dev>
In-Reply-To: <313005@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2173878993
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

W.r.t. azure-functions-core-tools, is the failure specific to the sandboxed darwin builds? FWIW builds from cache.nixos.org  do not use sandbox for Darwin builders, and `nix-build -A` _does_ substitute those even if `sandbox = true` in local Nix configuration.
