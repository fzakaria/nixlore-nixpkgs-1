From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.5 -> 2.4.7
Date: Wed, 30 Oct 2024 21:40:00 +0000
Message-ID: <352434.c2448468787@nixpkgs.nixlore.dev>
In-Reply-To: <352434@nixpkgs.nixlore.dev>
References: <352434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352434#issuecomment-2448468787
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this, @itepastra 💯
> 
> Please note that in order to successfully build on `aarch64-darwin` I had to add `NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";`

How would I go about fixing this?
Should I just add it to `configureFlags` in the optional `isDarwin` or is there something else
