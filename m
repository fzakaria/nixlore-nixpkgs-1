From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Windows DLL dependency linking
Date: Thu, 27 Jun 2024 21:06:54 +0000
Message-ID: <322546.c2195666823@nixpkgs.nixlore.dev>
In-Reply-To: <322546@nixpkgs.nixlore.dev>
References: <322546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322546#issuecomment-2195666823
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behaviour does seem like the intention behind https://github.com/NixOS/nixpkgs/commit/1086f093a94d57e5ce1db60407a7fdcf1ea047d2, which introduced that line of code. Looks good to me!
