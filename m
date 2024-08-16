From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: 2.8.2 -> 2.8.3
Date: Fri, 16 Aug 2024 21:17:39 +0000
Message-ID: <335172.r2243567674@nixpkgs.nixlore.dev>
In-Reply-To: <335172@nixpkgs.nixlore.dev>
References: <335172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335172#pullrequestreview-2243567674
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good, it builds, tests are passing and it appears to run as expected.

Could you please also mention CVE-2024-39840/https://github.com/advisories/GHSA-vcvg-6m26-26vr in addition to CVE-2024-43395/https://github.com/MCJack123/craftos2/security/advisories/GHSA-hr3w-wc83-6923 in the commit message?

Result of `nixpkgs-review pr 335172` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- craftos-pc
- vscode-extensions.jackmacwindows.craftos-pc
