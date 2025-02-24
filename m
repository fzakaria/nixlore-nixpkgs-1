From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Mon, 24 Feb 2025 19:01:56 +0000
Message-ID: <384099.c2679392446@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2679392446
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need some examples of actual non-trivial rebuilds

@Ericson2314 Sure, I can update the comments. `nix-init`, `nurl`, `nixd`, and `nix-du` all rely on the C++ Nix API, so those still need to point at upstream stable Nix.
