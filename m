From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn: fix a couple of build issues
Date: Sun, 01 Dec 2024 22:47:32 +0000
Message-ID: <359664.c2510286722@nixpkgs.nixlore.dev>
In-Reply-To: <359664@nixpkgs.nixlore.dev>
References: <359664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359664#issuecomment-2510286722
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run `python3 samples/mlp_learning_an_image_pytorch.py` after applying the fix in https://github.com/NVlabs/tiny-cuda-nn/issues/463.
