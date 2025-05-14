From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: Fix kernel compilation for gfx1010
Date: Wed, 14 May 2025 16:01:07 +0000
Message-ID: <406991.c2880775688@nixpkgs.nixlore.dev>
In-Reply-To: <406991@nixpkgs.nixlore.dev>
References: <406991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406991#issuecomment-2880775688
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw there is still some kernel in CK (1 test case) that is not working (i.e. kernel still runs but computation result is incorrect), but this is definitely better than nothing.
