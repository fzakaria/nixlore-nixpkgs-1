From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nyan
Date: Mon, 14 Apr 2025 09:57:17 +0000
Message-ID: <389710.c2801150971@nixpkgs.nixlore.dev>
In-Reply-To: <389710@nixpkgs.nixlore.dev>
References: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710#issuecomment-2801150971
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so the theory is that this package is 'actually' reproducible, and that the differences shown above are caused by the limitation of the `--check`/`--rebuild` feature on Darwin described in #396823 . I guess we can close this issue in favour of #396823 (and re-open when we see differences that cannot be described by that issue)
