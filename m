From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.4 -> 6.5
Date: Sun, 28 Apr 2024 22:23:59 +0000
Message-ID: <307484.c2081679420@nixpkgs.nixlore.dev>
In-Reply-To: <307484@nixpkgs.nixlore.dev>
References: <307484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307484#issuecomment-2081679420
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely cause of build failure is a change in defaults of `--enable-opaque-curses`.
