From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Tue, 20 Jan 2026 19:24:59 +0000
Message-ID: <334195.c3774567197@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-3774567197
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found an issue where using pkgconf (which we use at work by default), udev is unable to be found.

Does it work if you use `pkg-configUpstream`?
