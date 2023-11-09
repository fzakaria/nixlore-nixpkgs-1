From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20230517 -> 20231103
Date: Thu, 09 Nov 2023 08:03:00 +0000
Message-ID: <262271.c1803331646@nixpkgs.nixlore.dev>
In-Reply-To: <262271@nixpkgs.nixlore.dev>
References: <262271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262271#issuecomment-1803331646
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to [20231103](https://github.com/neomutt/neomutt/releases/tag/20231103). I had to switch to clang to compile neomutt because one test case is failing using gcc. The test case is trivial though so I have no clue why it fails with gcc.
