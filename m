From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: chirp
Date: Mon, 14 Apr 2025 09:56:42 +0000
Message-ID: <389716.c2801149445@nixpkgs.nixlore.dev>
In-Reply-To: <389716@nixpkgs.nixlore.dev>
References: <389716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389716#issuecomment-2801149445
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so the theory is that this package is 'actually' reproducible, and that the defferences shown above are caused by the limitation of the `--check`/`--rebuild` feature on Darwin described in #396823 . I guess we can close this issue in favour of #396823 (and re-open when we see differences that cannot be described by that issue)
