From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 08:30:07 +0000
Message-ID: <370750.c2609152635@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2609152635
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat any recommendations for where fixes should go? That is, should I add them to this branch and open new PRs, or have separate branches/PRs for fixes?

Additionally, any way to test such changes on Darwin? I have a MacBook Pro laptop, but its beyond its capacity to rebuild staging.
