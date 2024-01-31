From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.transformers: 4.37.1 -> 4.37.2
Date: Wed, 31 Jan 2024 10:19:47 +0000
Message-ID: <284852.c1918806662@nixpkgs.nixlore.dev>
In-Reply-To: <284852@nixpkgs.nixlore.dev>
References: <284852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284852#issuecomment-1918806662
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium shap is stuck in test phase. Langchain fails in teh checkphase. (no worries if you are busy, just thought that ou might want to know)

shap is preventing the review to finish, but I don't see any problem with merging
There are other failures, like flax, faster-whisper, but they have runtime dependency problems.
