From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Mon, 10 Mar 2025 21:04:31 +0000
Message-ID: <374694.c2711828237@nixpkgs.nixlore.dev>
In-Reply-To: <374694@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#issuecomment-2711828237
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. I removed the `preCheck` hook that disabled the failing Oryon tests, as now they are disabled upstream: https://github.com/FEX-Emu/FEX/pull/4309

(Tested, still runs HL2)
