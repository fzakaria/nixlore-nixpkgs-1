From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi02w: Add dtb for rpi-zero-2-w
Date: Sun, 01 Sep 2024 09:37:31 +0000
Message-ID: <338096.c2323257009@nixpkgs.nixlore.dev>
In-Reply-To: <338096@nixpkgs.nixlore.dev>
References: <338096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338096#issuecomment-2323257009
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the documentation I linked to says, it doesn't handle globs.  But I can get it to build manually now that I know the attribute:

@OfBorg build linux_rpi02w
