From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: Fix cross build for FreeBSD
Date: Sat, 02 Nov 2024 05:51:14 +0000
Message-ID: <339909.c2452880960@nixpkgs.nixlore.dev>
In-Reply-To: <339909@nixpkgs.nixlore.dev>
References: <339909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339909#issuecomment-2452880960
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have permission to change the PR to be on master, only @rhelmot can do that. There's no need to be on staging since this will cause no derivation changes except for cross-compiling to systems with `useLLVM = true`, which was previously broken
