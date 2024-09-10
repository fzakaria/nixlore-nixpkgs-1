From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 0.44 -> 0.45
Date: Tue, 10 Sep 2024 12:11:22 +0000
Message-ID: <340966.c2340521195@nixpkgs.nixlore.dev>
In-Reply-To: <340966@nixpkgs.nixlore.dev>
References: <340966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340966#issuecomment-2340521195
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this broke on darwin between [eb0e6df0 and aecefeaa](https://hydra.nixos.org/api/scmdiff?rev1=eb0e6df0cdd2641ec0651cd9802ff4cff3b3e915&uri=https%3A%2F%2Fgithub.com%2Fnixos%2Fnixpkgs.git&type=git&branch=&rev2=aecefeaa9e130455d5612394fb78fa6d0625fb8e) and is unrelated to the PR.
