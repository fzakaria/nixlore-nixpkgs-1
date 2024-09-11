From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.eth-account: 0.9.0 -> 0.13.3
Date: Wed, 11 Sep 2024 15:49:38 +0000
Message-ID: <341210.r2297687333@nixpkgs.nixlore.dev>
In-Reply-To: <341210@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210#pullrequestreview-2297687333
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`ckzg` is an unconditional dependency: https://github.com/ethereum/eth-account/blob/c862d31e7ee0ef0ebae78d35d403b0e241b8777c/eth_account/typed_transactions/base.py#L16

And needs to be packaged for this to work.
