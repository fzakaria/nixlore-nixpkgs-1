From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add preFetch hook
Date: Tue, 06 May 2025 13:07:47 +0000
Message-ID: <404488.c2854515332@nixpkgs.nixlore.dev>
In-Reply-To: <404488@nixpkgs.nixlore.dev>
References: <404488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404488#issuecomment-2854515332
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed testing this has already found one change that'll need to be made to the nixpkgs code for the next Git release: https://github.com/me-and/nixpkgs/blob/f49c4082105595d3ca4c30bba183d69e490a2410/pkgs/by-name/gi/git-tip/package.nix#L68-L70
