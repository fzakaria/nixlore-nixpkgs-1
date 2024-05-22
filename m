From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pywlroots: 0.16.8 -> 0.17.0, python3Packages.qtile: 0.25.0 -> 0.26.0, python3Packages.qtile-extras: 0.25.0 -> 0.26.0
Date: Wed, 22 May 2024 12:49:44 +0000
Message-ID: <313604.c2124716022@nixpkgs.nixlore.dev>
In-Reply-To: <313604@nixpkgs.nixlore.dev>
References: <313604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313604#issuecomment-2124716022
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks Arjan? Could you add libcst to the python dependencies for qtile? It's needed for `qtile migrate`

Added now, but `qtile migrate` doesn't work yet: `ModuleNotFoundError: No module named 'libcst.native'`
Will look into this later.
