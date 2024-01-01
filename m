From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 01 Jan 2024 22:56:34 +0000
Message-ID: <278130.c1873514440@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1873514440
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just pulled `master` again, but it still fails. If you wish to close, please provide instructions to build `libpng`, or for further debugging issue.

I just used the command you used. Also, the extractor is able to extract .tar.xz archives.

Can you clear your nix-store? You might have downloaded a broken archive and it's not being recognized.
