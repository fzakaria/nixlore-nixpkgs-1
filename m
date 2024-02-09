From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheldon: 0.7.3 -> 0.7.4
Date: Fri, 09 Feb 2024 17:08:19 +0000
Message-ID: <287249.r1872850785@nixpkgs.nixlore.dev>
In-Reply-To: <287249@nixpkgs.nixlore.dev>
References: <287249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287249#pullrequestreview-1872850785
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 287249` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sheldon
```
       > failures:
       >     deprecated_directories
       >     lock_and_source_deprecated_get_filter
       >
       > test result: FAILED. 7 passed; 2 failed; 0 ignored; 0 measured; 12 filtered out; finished in 0.02s
```
Result of `nixpkgs-review pr 287249` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sheldon
```
       > failures:
       >     deprecated_directories
       >
       > test result: FAILED. 8 passed; 1 failed; 0 ignored; 0 measured; 12 filtered out; finished in 2.72s
```
