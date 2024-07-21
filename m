From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: disable tests on FreeBSD
Date: Sun, 21 Jul 2024 03:01:51 +0000
Message-ID: <328776.c2241397399@nixpkgs.nixlore.dev>
In-Reply-To: <328776@nixpkgs.nixlore.dev>
References: <328776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328776#issuecomment-2241397399
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I misremembered - it's cpython that has the fallbackless code, not cffi. https://github.com/python/cpython/blob/c4c7097e64b0c9cb0081de8872b90594865c892b/Lib/ctypes/util.py#L224
