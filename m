From: "rodarima" <rodarima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Pass hostPlatform.gcc attribute
Date: Thu, 16 May 2024 11:23:47 +0000
Message-ID: <283460.c2114965136@nixpkgs.nixlore.dev>
In-Reply-To: <283460@nixpkgs.nixlore.dev>
References: <283460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283460#issuecomment-2114965136
X-GitHub-Login: rodarima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge this? NixOS continues to be broken when cross-compiling with specific `-march` flags.

Otherwise, can you provide workaround so we can switch to upstream nixpkgs? AFAIK, I cannot patch nixpkgs when using it as an input flake, so I cannot take that route either.
