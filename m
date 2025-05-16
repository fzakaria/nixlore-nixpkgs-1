From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 16 May 2025 16:34:41 +0000
Message-ID: <407434.c2887196587@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2887196587
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I just realized when using `nix build --rebuild` that the binaries built by `deno compile` are not built deterministically, which I somehow just assumed so far.

So I'm gonna convert this back to a draft. 

Unfortunately I'm not gonna have time to work on this next week, so this might lay around a little while now.
