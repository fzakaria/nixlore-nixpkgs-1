From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package: chkrootkit
Date: Fri, 02 Feb 2024 00:53:19 +0000
Message-ID: <285643.c1922589647@nixpkgs.nixlore.dev>
In-Reply-To: <285643@nixpkgs.nixlore.dev>
References: <285643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285643#issuecomment-1922589647
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As was explained in the issue you linked:

> This is a false-positive

Chkrootkit is designed to work on a normal Linux system, which NixOS is not. Thus, it interprets normal behavior (like the lack of `/usr/lib` and `/sbin`) to be a virus.
