From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 01:14:07 +0000
Message-ID: <289108.c1947591413@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947591413
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the apple frameworks to `buidInputs` since they seem like libraries. I can change it back if there's some particular need for them to be in `nativeBuildInputs`. I also squashed the commit history since @drupol suggested it (on matrix).

I tried building again on aaeaec2ed7f02e49172624c245933397eaec2d6d (with `nix-build -A ollama`) and I'm back to seeing errors for Metal and Accelerate being missing
