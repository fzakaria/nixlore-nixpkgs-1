From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pywlroots: 0.16.8 -> 0.17.0, python3Packages.qtile: 0.25.0 -> 0.26.0, python3Packages.qtile-extras: 0.25.0 -> 0.26.0
Date: Wed, 22 May 2024 21:50:39 +0000
Message-ID: <313604.c2125830461@nixpkgs.nixlore.dev>
In-Reply-To: <313604@nixpkgs.nixlore.dev>
References: <313604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313604#issuecomment-2125830461
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, added `python-dateutil` to `qtile-extras` deps, because [one of its tests depends on it](https://github.com/elParaguayo/qtile-extras/blob/1df9f1b017cd453254326acb948df4d0fc2f8965/test/widget/test_livefootballscores.py#L380)
