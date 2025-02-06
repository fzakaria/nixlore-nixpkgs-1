From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Thu, 06 Feb 2025 09:18:22 +0000
Message-ID: <375144.c2639243924@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2639243924
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update `open-webui` to version 0.5.10 and noticed a few issues:

- langfuse (missing `requests` dep, fix in #379779)
- duckduckgo-search (relax `primp` dep)
- pymilvius (missing `milvius-lite` dep, `milvius-lite` is missing in `nixpkgs`)
- qdrant-client (missing `portalocker` dep, fix in #379779)
- youtube-transcript-api (change build system, missing `defusedxml` dep, fix in #379779)

There might be some more, but I don't have the energy at the moment to fix all of them.
