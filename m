From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.05] Kernel updates for 2024-08-19
Date: Thu, 22 Aug 2024 14:43:42 +0000
Message-ID: <335741.c2304853524@nixpkgs.nixlore.dev>
In-Reply-To: <335741@nixpkgs.nixlore.dev>
References: <335741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335741#issuecomment-2304853524
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested kernels 5.15, 6.1, 6.6 and 6.10 with NixOS 24.05 and the PR at hand on my laptop: All kernels boot properly and plasma5 works fine.   In particular, this update fixes https://github.com/NixOS/nixpkgs/issues/330685 with kernels 6.1 and 6.6.
