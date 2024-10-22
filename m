From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Tue, 22 Oct 2024 07:22:32 +0000
Message-ID: <334195.c2428458882@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2428458882
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an important difference between the two in `nixpkgs` tho:
`pkg-config` is patched to ignore `Requires.private` for `--cflags` without `--static`, whereas `libpkgconf` is not. I believe such a change also has to be made for `pkgconf` to be viable.
