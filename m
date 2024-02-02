From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 02 Feb 2024 22:18:49 +0000
Message-ID: <262107.c1924783667@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1924783667
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. Where is that `nixpkgs-pr-checkout` file?

No-no this is just one of the multiple Nixpkgs checkouts that I have side by side.

> Fascinating--I cannot repro using bare `nix-build -A sbcl`. It finds `env` just fine here on a relatively simple nixos VM.

This is via Rosetta? Although it should not be easy to affect this…

> Tangent: with `bootstrapLisp` being overridable you can do:

Well, it is also good to have faster Hydra builds afterwards!  (But thanks)
