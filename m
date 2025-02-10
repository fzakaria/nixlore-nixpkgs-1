From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Mon, 10 Feb 2025 16:49:13 +0000
Message-ID: <375910.c2648648480@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2648648480
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardware acceleration for both `ollama` and `whisper-cpp` works on my `AMD RX 6900 XT` GPU.

I no longer need to pin the package version (as described in [my comment above](https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2608558305)).

I've seen comments removing the `nixpkgs.config.rocmSupport = true;`, that is not necessary anymore.
