From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Sun, 13 Jul 2025 20:58:19 +0000
Message-ID: <422975.c3067297704@nixpkgs.nixlore.dev>
In-Reply-To: <422975@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#issuecomment-3067297704
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good from my side :+1: 

:question: Out of curiosity: Did you already evaluate how many hashes would actually change if `fetcherVersion` was set to 2, already? I would not expect a lot.

Since the original issue seemed OS-dependent and only occurred under specific circumstances, I would have expected Hydra builds to have failed if wrong hashes were submitted in PRs.
