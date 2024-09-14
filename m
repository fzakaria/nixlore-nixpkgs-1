From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentence-transformers: 2.7.0 -> 3.1.0
Date: Sat, 14 Sep 2024 19:10:05 +0000
Message-ID: <341872.c2351110655@nixpkgs.nixlore.dev>
In-Reply-To: <341872@nixpkgs.nixlore.dev>
References: <341872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341872#issuecomment-2351110655
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taha-yassine this seems to break aider-chat, if you can have a look when you have a moment. Perhaps relaxing the dependency could be enough.
@natsukium this seems to break manifest-ml, langchain-huggingface
@fab this seems to break llama-index-embeddings-huggingface
