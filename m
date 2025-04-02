From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Wed, 02 Apr 2025 19:44:41 +0000
Message-ID: <392965.c2773562978@nixpkgs.nixlore.dev>
In-Reply-To: <392965@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#issuecomment-2773562978
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./result/bin/krep 'krep' pkgs/by-name/kr/krep/package.nix
Warning: Line printing forces single-threaded mode (-t ignored).
pkgs/by-name/kr/krep/package.nix:  pname = "krep";
pkgs/by-name/kr/krep/package.nix:    repo = "krep";
pkgs/by-name/kr/krep/package.nix:    homepage = "https://github.com/davidesantangelo/krep";
pkgs/by-name/kr/krep/package.nix:    changelog = "https://github.com/davidesantangelo/krep/releases/tag/v${finalAttrs.version}";
--- Total Matches: 4 ---
Search completed in 0.0001 seconds (14.11 MB/s)
Search details:
  - File size: 0.00 MB (952 bytes)
  - Pattern length: 4 characters
  - Pattern type: Literal text
  - Execution: Single-threaded (1 thread)
  - Algorithm used: Boyer-Moore-Horspool
  - SIMD Available: No (Using scalar algorithms)
  - Case-sensitive search
```

The application supports printing matches now
