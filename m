From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode_3: fix build with clang 16
Date: Thu, 09 Nov 2023 16:49:31 +0000
Message-ID: <266394.c1804191774@nixpkgs.nixlore.dev>
In-Reply-To: <266394@nixpkgs.nixlore.dev>
References: <266394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266394#issuecomment-1804191774
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266394` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- rubyPackages_2_7.dep-selector-libgecode

  5 packages built:

- gecode_3
- rubyPackages.dep-selector-libgecode (rubyPackages_3_1.dep-selector-libgecode)
- rubyPackages_3_0.dep-selector-libgecode
- rubyPackages_3_2.dep-selector-libgecode
- rubyPackages_3_3.dep-selector-libgecode
