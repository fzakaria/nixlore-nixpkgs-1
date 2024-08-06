From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.cython
Date: Tue, 06 Aug 2024 02:28:22 +0000
Message-ID: <332407.c2270250466@nixpkgs.nixlore.dev>
In-Reply-To: <332407@nixpkgs.nixlore.dev>
References: <332407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332407#issuecomment-2270250466
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your config doesn't have the word cython in it. You could at least post the output of `nixos-rebuild build --show-trace`.
