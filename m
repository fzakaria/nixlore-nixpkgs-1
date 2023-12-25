From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix home-assistant (and possibly others) dependencies on non-x86
Date: Mon, 25 Dec 2023 09:01:23 +0000
Message-ID: <276649.c1868870104@nixpkgs.nixlore.dev>
In-Reply-To: <276649@nixpkgs.nixlore.dev>
References: <276649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276649#issuecomment-1868870104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable.

Maybe `x86_64-darwin` could be added, but perhaps we/@fabaff don't care about complicating things.  Upstream says
> MacOSX should also work with GCC/LLVM.
