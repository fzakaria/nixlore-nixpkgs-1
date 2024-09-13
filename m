From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] cntb: 1.4.8 -> 1.4.12
Date: Fri, 13 Sep 2024 19:19:29 +0000
Message-ID: <341455.c2350002320@nixpkgs.nixlore.dev>
In-Reply-To: <341455@nixpkgs.nixlore.dev>
References: <341455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341455#issuecomment-2350002320
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hasn't ofborg built the derivation also for `darwin_x86_64` in #341386?

It got stuck due to the lack of darwin runners. Should also fail if it ever ran.
