From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 11.1.2 -> 11.1.3, build from source
Date: Wed, 12 Feb 2025 01:35:07 +0000
Message-ID: <334933.c2652439874@nixpkgs.nixlore.dev>
In-Reply-To: <334933@nixpkgs.nixlore.dev>
References: <334933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334933#issuecomment-2652439874
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!
Adding a python with setuptools for the `aarch64-linux` build seems to fix the issue.
I got it building on my environment (`nix-build -A super-productivity --system aarch64-linux`) , so it sould be fixed now.
