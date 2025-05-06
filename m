From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.wandb: 0.19.8 -> 0.19.10
Date: Tue, 06 May 2025 10:53:38 +0000
Message-ID: <398221.c2854130875@nixpkgs.nixlore.dev>
In-Reply-To: <398221@nixpkgs.nixlore.dev>
References: <398221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398221#issuecomment-2854130875
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having issues with this library depending on `protobuf < 6` and cannot build it. This has been solved in 0.19.10 with  commit https://github.com/wandb/wandb/commit/191275f748898e7d5b51fbf035cfe7b83bc3a692 .
