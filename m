From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 10 Jul 2024 17:22:28 +0000
Message-ID: <324672.c2221068585@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2221068585
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no problem - appreciate you taking the time to review. Yeah for the cutensor PR, I extracted all the hashes with a script, I didn't know of the official nvidia redist files, so they are all from `nix-prefetch-url` or `nix-hash` so should all be valid.
