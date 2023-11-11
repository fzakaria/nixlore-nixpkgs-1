From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Sat, 11 Nov 2023 14:48:15 +0000
Message-ID: <266172.r1726068212@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#pullrequestreview-1726068212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems okay *if* it stays temporary. It's kind of funny how often something relating to C++ FFI breaks in Haskell exclusively on darwin…
