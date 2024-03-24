From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 18:26:21 +0000
Message-ID: <298687.r1956617397@nixpkgs.nixlore.dev>
In-Reply-To: <298687@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#pullrequestreview-1956617397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eth-keys is missing passthru.optional-dependencies, so is rlp
