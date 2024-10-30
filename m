From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.5 -> 2.4.7
Date: Wed, 30 Oct 2024 19:37:44 +0000
Message-ID: <352434.r2406101853@nixpkgs.nixlore.dev>
In-Reply-To: <352434@nixpkgs.nixlore.dev>
References: <352434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352434#pullrequestreview-2406101853
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this, @itepastra 💯

Please note that in order to successfully build on `aarch64-darwin` I had to add `NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";`
