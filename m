From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Sat, 30 Nov 2024 17:52:22 +0000
Message-ID: <360320.c2509095174@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2509095174
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we start using `staging`, especially when we are just before NixOS 24.11 release? (Lisp packages are super quick to rebuild, but Hydra seems to have some per-derivation slowness)
