From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: ignore a failing test on aarch64-darwin for now
Date: Wed, 04 Jun 2025 16:01:02 +0000
Message-ID: <413916.c2940581579@nixpkgs.nixlore.dev>
In-Reply-To: <413916@nixpkgs.nixlore.dev>
References: <413916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413916#issuecomment-2940581579
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the other issue, because the package build fine in nixpkgs on a M1. But yes, revert is also an option.

I'm running nixpkgs-review on aarch64-darwin + x86_64-linux
