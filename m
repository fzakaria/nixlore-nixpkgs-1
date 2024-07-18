From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynitrokey: 0.4.47 -> 0.4.49
Date: Thu, 18 Jul 2024 16:39:04 +0000
Message-ID: <328197.r2186384707@nixpkgs.nixlore.dev>
In-Reply-To: <328197@nixpkgs.nixlore.dev>
References: <328197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328197#pullrequestreview-2186384707
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 328197` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey (python312Packages.pynitrokey)
- pynitrokey.dist (python312Packages.pynitrokey.dist)
- python311Packages.pynitrokey
- python311Packages.pynitrokey.dist

all packages build just fine, but running either pynitrokey or nitrokey-app2 results in `AttributeError: module 'cryptography.hazmat.bindings._rust.openssl' has no attribute 'hashes'`
