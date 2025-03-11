From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logdy: 0.13.1 -> 0.16.0
Date: Tue, 11 Mar 2025 00:09:06 +0000
Message-ID: <388263.c2712125540@nixpkgs.nixlore.dev>
In-Reply-To: <388263@nixpkgs.nixlore.dev>
References: <388263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388263#issuecomment-2712125540
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usually the fix is `__darwinAllowLocalNetworking = true;`, i don't know darwin that much myself, i just sometimes make use of the community builder. (this review used multiple builders to test a PR to nixpkgs-review i'm working on)
