From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.80.1 -> 1.81.1
Date: Sun, 18 Aug 2024 01:40:33 +0000
Message-ID: <334841.c2295056494@nixpkgs.nixlore.dev>
In-Reply-To: <334841@nixpkgs.nixlore.dev>
References: <334841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334841#issuecomment-2295056494
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build has been broken since `circt-1.61.0`. But it seems to be a single test, so I'll try to create a PR to fix it.

https://hydra.nixos.org/job/nixpkgs/trunk/circt.x86_64-darwin/all
