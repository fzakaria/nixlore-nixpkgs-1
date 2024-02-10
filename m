From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Sat, 10 Feb 2024 20:40:05 +0000
Message-ID: <287594.c1937115654@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1937115654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- For the jobset and doing comparisons, isn't it better to base the branch on some commit that's known to be relatively good?  I see some commits there that are only present on `staging` so far.
- I assume you'll prefer `x86_64-linux` for the jobset, right?  (Starting fixes with just one platform seems the best approach.)
