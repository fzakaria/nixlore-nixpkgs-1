From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.nix: `cannot initialize fsdev 'sa'`
Date: Fri, 29 Nov 2024 15:15:58 +0000
Message-ID: <359782.c2508015357@nixpkgs.nixlore.dev>
In-Reply-To: <359782@nixpkgs.nixlore.dev>
References: <359782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359782#issuecomment-2508015357
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `git bisect`, the culprit is https://github.com/NixOS/nixpkgs/commit/97ed6b4565e76286062e6942517a71ae4c9cac72

@Ma27
