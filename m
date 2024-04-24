From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.quil: 0.7.1 -> 0.9.1
Date: Wed, 24 Apr 2024 21:10:11 +0000
Message-ID: <305883.c2075848859@nixpkgs.nixlore.dev>
In-Reply-To: <305883@nixpkgs.nixlore.dev>
References: <305883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305883#issuecomment-2075848859
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures, nixos x86_64.

To get this building on darwin (tested macos 12 x86_64), `quil` needs `buildInput` `libiconv` and `qcs-sdk-python` needs `libiconv`, `Security` & `SystemConfiguration`.
