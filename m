From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.7 -> 0.5.11
Date: Tue, 01 Oct 2024 23:45:15 +0000
Message-ID: <345372.c2387273670@nixpkgs.nixlore.dev>
In-Reply-To: <345372@nixpkgs.nixlore.dev>
References: <345372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345372#issuecomment-2387273670
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

langchain-chroma is current at 0.1.4 (PR https://github.com/NixOS/nixpkgs/pull/341921) but contains a testing error upstream. 

Merging #345803 will let langchain-chroma pass all tests and unblock your PR.
