From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Man pages losing their colors starting from 23.11
Date: Thu, 28 Mar 2024 15:56:52 +0000
Message-ID: <299779.c2025561093@nixpkgs.nixlore.dev>
In-Reply-To: <299779@nixpkgs.nixlore.dev>
References: <299779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299779#issuecomment-2025561093
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/info-gnu/2023-07/msg00001.html

> The "sgr" device control command, which dynamically configured support
> for ISO 6429/ECMA-48 SGR escape sequences (and restored traditional
> overstriking behavior if disabled), has been removed.  It took effect
> only at page boundaries.  grotty's "-c" command-line option and the
> GROFF_NO_SGR environment variable remain supported.

So not a bug here. `export GROFF_NO_SGR=1` restores the behaviour prior to 23.11.
