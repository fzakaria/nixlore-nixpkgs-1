From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: clean up file names
Date: Fri, 27 Feb 2026 09:29:30 +0000
Message-ID: <290000.c3971793795@nixpkgs.nixlore.dev>
In-Reply-To: <290000@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000#issuecomment-3971793795
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `libreoffice` which relies on the specific names:
https://github.com/NixOS/nixpkgs/blob/381d72c7917f23bf107c7383237001f89f1d7cfa/pkgs/applications/office/libreoffice/default.nix#L189-L196

Not sure how `rewrite` changes the names with this patch to fix it up myself, could you take a look?

Error:
```
cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
```
