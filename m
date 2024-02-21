From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,rustc: 1.75.0 -> 1.76.0
Date: Wed, 21 Feb 2024 13:07:55 +0000
Message-ID: <289940.r1893153771@nixpkgs.nixlore.dev>
In-Reply-To: <289940@nixpkgs.nixlore.dev>
References: <289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289940#pullrequestreview-1893153771
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Even managed to get the VM tests for kernel with Rust building by cherry-picking ruff 0.2.2 and disabling all tests in python3.pkgs.eventlet.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
