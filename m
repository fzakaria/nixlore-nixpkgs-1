From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Wed, 07 Aug 2024 04:35:22 +0000
Message-ID: <327653.c2272600168@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2272600168
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can’t reproduce build failure on `aarch64-darwin` with and without Nix sandbox. Perhaps it’s really something specific to `x86_64-darwin`.
