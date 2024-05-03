From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Fri, 03 May 2024 15:41:57 +0000
Message-ID: <307184.c2093267708@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2093267708
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @annaleeleaves - Note that I didn't get a notification for your edit which added suggested changes, so I was unaware of it until now.

Also ambiguous to me is whether the suggestions address your comment that the symbols are duplicated. I had a quick look for duplicated symbols with nm building `pkgsStatic.pkgsLLVM.llvmPackages_17.libcxx`, but I don't see them. If the problem is still present please would you mind sharing what test I can use as to whether it's right?
