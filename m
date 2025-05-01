From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix building on aarch64-linux
Date: Thu, 01 May 2025 20:32:22 +0000
Message-ID: <403424.c2845711546@nixpkgs.nixlore.dev>
In-Reply-To: <403424@nixpkgs.nixlore.dev>
References: <403424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403424#issuecomment-2845711546
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the things NIX_CFLAGS_COMPILE tried to prevent only comes up on aarch64 instead of different versions.

Then `&&` instead of `||`?
