From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb @ 0.5.5: Cherry-pick patches for compatibility past pydantic 1.9
Date: Wed, 18 Sep 2024 17:23:04 +0000
Message-ID: <342846.c2359026596@nixpkgs.nixlore.dev>
In-Reply-To: <342846@nixpkgs.nixlore.dev>
References: <342846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342846#issuecomment-2359026596
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342846` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  10 packages built:

- open-webui
- open-webui.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
