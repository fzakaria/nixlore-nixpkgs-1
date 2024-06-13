From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 10:20:45 +0000
Message-ID: <319053.c2165238182@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2165238182
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, we need three things.
1. create `__init__.py` in `postPatch` phase [ref](https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637848253)
2. move `rapidocr_onnxruntime` to `rapidocr_onnxruntime/rapidocr_onnxruntime` in `preBuild` phase [ref](https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637927181)
3. revert the operation 2 in `preCheck` phase (maybe `postBuild` phase is ok) [ref](https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637955272)
