From: "kasper93" <kasper93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 7.349.0 -> 7.351.0
Date: Fri, 06 Jun 2025 10:28:04 +0000
Message-ID: <409775.c2948815674@nixpkgs.nixlore.dev>
In-Reply-To: <409775@nixpkgs.nixlore.dev>
References: <409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409775#issuecomment-2948815674
X-GitHub-Login: kasper93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisected `libplacebo` down to [haasn/libplacebo@4c6d99e](https://github.com/haasn/libplacebo/commit/4c6d99edee23284f93b07f0f045cd660327465eb)

Support for older shaderc will be restored in https://code.videolan.org/videolan/libplacebo/-/merge_requests/707, but I would suggest also updating shaderc to recent version while you are updating libplacebo.

Thanks for reporting this issue.
