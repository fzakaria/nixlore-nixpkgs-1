From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Tue, 15 Oct 2024 11:45:58 +0000
Message-ID: <348568.c2413688715@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2413688715
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux` builds fine, but `aarch64-darwin` doesn't. It appears that it is already broken in some way before this change. Is anyone aware of any details?
