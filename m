From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sat, 21 Sep 2024 07:05:16 +0000
Message-ID: <339195.c2365036189@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-2365036189
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply.  I have give my opinion about **"the ensure* anti-pattern"** in https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-2364867383

I think we can improve it instead of just delete it and use a worse solution to just make less promise to user.
