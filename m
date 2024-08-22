From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pgvector: 0.2.4 -> 0.3.2; postgresql16Packages.pgvector: 0.6.2 -> 0.7.4
Date: Thu, 22 Aug 2024 13:37:47 +0000
Message-ID: <336456.c2304698485@nixpkgs.nixlore.dev>
In-Reply-To: <336456@nixpkgs.nixlore.dev>
References: <336456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336456#issuecomment-2304698485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the test on darwin as it fails to start postgresql in the sandbox.
I will look into the reason for the failure of aarch64-linux and llama-index.
