From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix darwin build
Date: Thu, 26 Dec 2024 00:42:25 +0000
Message-ID: <366504.c2562043024@nixpkgs.nixlore.dev>
In-Reply-To: <366504@nixpkgs.nixlore.dev>
References: <366504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366504#issuecomment-2562043024
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and getting LLVM to add unw_strerror still will not fix darwin until darwin adds it to their `libSystem` since this isn't using the upstream llvm libunwind anyway. i did put together a change to that added `unw_strerror` to the darwin stub but decided against including it. 

nonetheless -- none of this should be blocking on this PR.
