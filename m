From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: ignore implicit int warnings
Date: Wed, 22 Nov 2023 03:01:37 +0000
Message-ID: <269034.c1822014315@nixpkgs.nixlore.dev>
In-Reply-To: <269034@nixpkgs.nixlore.dev>
References: <269034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269034#issuecomment-1822014315
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * build no longer fails when compiling the configuration programs but x64-darwin [fails](https://github.com/NixOS/nixpkgs/pull/269034/checks?check_run_id=18910635430) in post-installation fixup.

Add `-headerpad_max_install_names` to `env.NIX_LDFLAGS` conditionally on x86_64-darwin.
