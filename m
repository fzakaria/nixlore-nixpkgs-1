From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bentoml: 1.1.7 -> 1.1.9
Date: Mon, 13 Nov 2023 02:48:00 +0000
Message-ID: <267078.r1726476612@nixpkgs.nixlore.dev>
In-Reply-To: <267078@nixpkgs.nixlore.dev>
References: <267078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267078#pullrequestreview-1726476612
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to replace pynvml with nvidia-ml-py.
https://github.com/bentoml/BentoML/commit/a59750c5044bab60b6b3765e6c17041fd8984712
