From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfutils: rebase cxx-header-collision.patch, fix for FreeBSD
Date: Thu, 12 Jun 2025 02:24:00 +0000
Message-ID: <415087.c2964811971@nixpkgs.nixlore.dev>
In-Reply-To: <415087@nixpkgs.nixlore.dev>
References: <415087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415087#issuecomment-2964811971
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"haha", she thought, "this patch does not affect linux or darwin, so it can go straight to master!" Unfortunately, she did not realize that the relevant version of elfutils had not yet reached master.

I also had to add an additional commit that actually fixes the freebsd build. It is, unfortunately, an enormous mess.
