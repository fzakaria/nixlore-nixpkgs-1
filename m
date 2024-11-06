From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.5.0 -> 3.6.1
Date: Wed, 06 Nov 2024 03:23:50 +0000
Message-ID: <352065.c2458652726@nixpkgs.nixlore.dev>
In-Reply-To: <352065@nixpkgs.nixlore.dev>
References: <352065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352065#issuecomment-2458652726
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nikstur and @thillux ! Can you make `jitterentropy` input optional (gated behind a `withJitterentropy` argument maybe), as it's only available for Linux platforms? The latest change has prevented `keepassxc` from being able to build on Darwin.
