From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-synapse: split into multiple packages in by-name
Date: Sat, 22 Feb 2025 16:14:44 +0000
Message-ID: <382659.c2676285564@nixpkgs.nixlore.dev>
In-Reply-To: <382659@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659#issuecomment-2676285564
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tools` shuffling broke the eval of `matrix-synapse.tools` attribute. Attempted to fix as:
- https://github.com/NixOS/nixpkgs/pull/384282
