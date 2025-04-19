From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python39 bpython sphinx
Date: Sat, 19 Apr 2025 18:16:46 +0000
Message-ID: <400126.c2816812718@nixpkgs.nixlore.dev>
In-Reply-To: <400126@nixpkgs.nixlore.dev>
References: <400126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400126#issuecomment-2816812718
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpython/setup.py handles the sphinx import error. it turns out that bpython.nix does not use setup.py ?
