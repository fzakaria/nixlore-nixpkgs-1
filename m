From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: add optional-dependencies.zstd; streamlink: add the decompress extra
Date: Tue, 17 Jun 2025 03:47:45 +0000
Message-ID: <397479.c2978829804@nixpkgs.nixlore.dev>
In-Reply-To: <397479@nixpkgs.nixlore.dev>
References: <397479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397479#issuecomment-2978829804
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `python3Packages.urllib3.passthru.tests` also fails on master. `nativeCheckInputs` on urllib3 appear to be out of sync, I assume because tests don't normally run for urllib3 builds (outside of `passthru.tests`). I feel like fixing that is of out of scope for this PR.
