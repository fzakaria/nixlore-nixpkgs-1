From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-05-25
Date: Wed, 29 May 2024 11:42:16 +0000
Message-ID: <315478.c2137207708@nixpkgs.nixlore.dev>
In-Reply-To: <315478@nixpkgs.nixlore.dev>
References: <315478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315478#issuecomment-2137207708
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to wait a little and for the critical bugs to be ironed out. There have been filesystem corruptions that were fixed a few patch versions in. One time even in .8: https://www.phoronix.com/news/Linux-4.19-4.20-BLK-MQ-Fix. Xanmod usually promotes EDGE to MAIN in a similar time frame so I think that's good to copy.

Let's do all of that in a separate PR though.
