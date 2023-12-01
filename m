From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] libserdes: link with libc++ libc++abi; fix darwin build
Date: Fri, 01 Dec 2023 05:49:47 +0000
Message-ID: <271354.c1835508109@nixpkgs.nixlore.dev>
In-Reply-To: <271354@nixpkgs.nixlore.dev>
References: <271354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271354#issuecomment-1835508109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no derivation change for x64 linux
Result of `nixpkgs-review pr 271354` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

<hr>

Result of `nixpkgs-review pr 271354` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- kcat
- libserdes
- libserdes.dev
