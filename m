From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: respect NIX_BUILD_CORES for image compression
Date: Sat, 15 Jun 2024 08:55:03 +0000
Message-ID: <319715.r2120285640@nixpkgs.nixlore.dev>
In-Reply-To: <319715@nixpkgs.nixlore.dev>
References: <319715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319715#pullrequestreview-2120285640
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to double check my understanding. I thought `NIX_BUILD_CORES` was used for things that cant detect the amount of cores themselves.    Doesn't `--threads=0` make compression commands already determine the value from `/proc` appropriately?

apart from that looks good to me
