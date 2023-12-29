From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.accelerate: 0.24.1 -> 0.25.0
Date: Fri, 29 Dec 2023 02:25:44 +0000
Message-ID: <277397.c1871682317@nixpkgs.nixlore.dev>
In-Reply-To: <277397@nixpkgs.nixlore.dev>
References: <277397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277397#issuecomment-1871682317
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add `safetensor` to `propagatedBuildInputs`?
https://github.com/huggingface/accelerate/blob/d08c23c20975f39393b431143237c193733e7bb8/setup.py#L57
