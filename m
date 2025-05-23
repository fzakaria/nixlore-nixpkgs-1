From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 09:19:31 +0000
Message-ID: <409244.c2903819564@nixpkgs.nixlore.dev>
In-Reply-To: <409244@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#issuecomment-2903819564
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that pymupdf4llm v0.0.24 depends on pymupdf>=1.25.5, but nixpkgs's pymupdf version is 1.25.2. So I will downgrade pymupdf4llm version.

How about using `pythonRelaxDeps`?
