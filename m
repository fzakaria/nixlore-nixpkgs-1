From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.vllm: 0.6.2 -> 0.7.1
Date: Tue, 04 Feb 2025 09:21:30 +0000
Message-ID: <379165.c2633320076@nixpkgs.nixlore.dev>
In-Reply-To: <379165@nixpkgs.nixlore.dev>
References: <379165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379165#issuecomment-2633320076
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that recent releases of vllm require xgrammar which is pain to build from source.

The PyPI provided wheels do not include aarch64-linux yet. Issue for inclusion of aarch64-linux wheels is here: https://github.com/mlc-ai/xgrammar/issues/172
