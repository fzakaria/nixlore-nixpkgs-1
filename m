From: "sapphire-arches" <sapphire-arches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Fri, 20 Jun 2025 01:48:25 +0000
Message-ID: <418303.c2989575469@nixpkgs.nixlore.dev>
In-Reply-To: <418303@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#issuecomment-2989575469
X-GitHub-Login: sapphire-arches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of the PR doesn't do a fantastic job of taking advantage of parallel jobs. Perhaps a custom makefile could help, but I'm not sure how to integrate that in to a hook. The upstream makefile is unsuitable because it expects to build only a single platform variant, while we need to build/package all variants.
