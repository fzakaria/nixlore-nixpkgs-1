From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Thu, 01 Aug 2024 18:56:07 +0000
Message-ID: <299385.c2263755384@nixpkgs.nixlore.dev>
In-Reply-To: <299385@nixpkgs.nixlore.dev>
References: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385#issuecomment-2263755384
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phiadaarr  Do you really need `python3Packages.jupyter`? `python3Packages.notebook` should cover most of use cases.
