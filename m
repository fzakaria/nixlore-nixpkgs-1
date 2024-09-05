From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Thu, 05 Sep 2024 09:04:08 +0000
Message-ID: <303651.c2330992854@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2330992854
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package version to `13.3.re1` how would I do that

I updated the version to `13.3.rel1` in https://github.com/NixOS/nixpkgs/pull/339744 but still the same issue persists (the binaries built by arm are still tied to python3.8 which we do not have in nixpkgs anymore).
