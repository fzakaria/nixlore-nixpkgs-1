From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sat, 13 Jul 2024 18:47:37 +0000
Message-ID: <326880.c2227044545@nixpkgs.nixlore.dev>
In-Reply-To: <326880@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#issuecomment-2227044545
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how to actually do that, lol, hence it's still in draft

afaik `meta.platforms = lib.platforms.unix ++ lib.platforms.windows` should take care of that
