From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castxml: unbreak binary by adding llvm to buildInputs
Date: Sat, 08 Jun 2024 01:32:30 +0000
Message-ID: <318140.r2105550696@nixpkgs.nixlore.dev>
In-Reply-To: <318140@nixpkgs.nixlore.dev>
References: <318140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318140#pullrequestreview-2105550696
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM: `nix-build -A castxml.tests` succeeds on x64 linux/darwin

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
