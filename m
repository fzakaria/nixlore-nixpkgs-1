From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xattr: 1.0.0 -> 1.1.0
Date: Fri, 02 Feb 2024 23:25:39 +0000
Message-ID: <285864.c1924899507@nixpkgs.nixlore.dev>
In-Reply-To: <285864@nixpkgs.nixlore.dev>
References: <285864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285864#issuecomment-1924899507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried enabling tests but they fail with `OSError: [Errno 95] Operation not supported` on ext4 and something else on ZFS (which is probably related to normalization).
