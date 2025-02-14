From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textnets: fix build on darwin, python312Packages.blis: fallback to generic architecure when needed
Date: Fri, 14 Feb 2025 22:32:33 +0000
Message-ID: <382088.c2660388094@nixpkgs.nixlore.dev>
In-Reply-To: <382088@nixpkgs.nixlore.dev>
References: <382088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382088#issuecomment-2660388094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Command: `nixpkgs-review pr 382088 --skip-package-regex .*private-gpt --skip-package-regex .*llama-index-readers`

Skipped a few packages because they are hanging forever on darwin.
