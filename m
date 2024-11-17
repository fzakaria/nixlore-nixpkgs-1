From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_9: 1.9.2 -> 1.9.3
Date: Sun, 17 Nov 2024 16:35:01 +0000
Message-ID: <356568.c2481357909@nixpkgs.nixlore.dev>
In-Reply-To: <356568@nixpkgs.nixlore.dev>
References: <356568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356568#issuecomment-2481357909
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GBT55 I'd suggest using an overlay (temporarily) as even if this gets merged now, it'll still take time to be built by hydra. You can see an example of the overlay I'm using here: https://gitea.com/techknowlogick/tklk-flake/commit/eee906b5026de9bee6ff8cf1f23874b2c5455655 Note: I don't suggest that you use my flake directly, as it's not built for general consumption, but the overlay that I linked can be copied into your local nix config
