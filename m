From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 19:13:34 +0000
Message-ID: <402342.c2833600037@nixpkgs.nixlore.dev>
In-Reply-To: <402342@nixpkgs.nixlore.dev>
References: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342#issuecomment-2833600037
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things to note: 
1. We don't supply `code` as an executable.
2. If you have installed the `code-cursor` package, `cursor` should be on your path.
3. "Install to path" is meaningless in nixos. (In other *nixes, it might mean "add a symlink to `/usr/bin` or `/opt/bin` but those don't exist in NixOS.)

There's an unrelated bug that the cursor window isn't appearing correctly under wayland. I initially thought that was your issue (and is one I"m trying to track down).

Does this solve your concern?
