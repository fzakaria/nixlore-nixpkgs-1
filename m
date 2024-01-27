From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Sat, 27 Jan 2024 05:18:49 +0000
Message-ID: <283915.r1846881567@nixpkgs.nixlore.dev>
In-Reply-To: <283915@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#pullrequestreview-1846881567
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not a blocker for merging, but it might better to do
```nix
passthru.tests.levenshtein = python3Packages.levenshtein.override {
  rapidfuzz-cpp = finalAttrs.finalPackage;
};
```

Reviewed-by: illustris <illustris@users.noreply.github.com>
