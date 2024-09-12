From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libogg: allow dependents to find it with cmake
Date: Thu, 12 Sep 2024 14:03:38 +0000
Message-ID: <338338.c2346395414@nixpkgs.nixlore.dev>
In-Reply-To: <338338@nixpkgs.nixlore.dev>
References: <338338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338338#issuecomment-2346395414
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approval! I've been waiting for this for a while now. Reading the diff made me feel that this could use a better comment, which is added now. For reference, Arch Linux also distributes these `OggConfig.cmake` files:

https://archlinux.org/packages/extra/x86_64/libogg/

I will give @ehmry a day or 2 to reply, and will merge afterwards.
