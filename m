From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: fix darwin and more broadly clang builds
Date: Wed, 07 Aug 2024 23:05:47 +0000
Message-ID: <330670.c2274492780@nixpkgs.nixlore.dev>
In-Reply-To: <330670@nixpkgs.nixlore.dev>
References: <330670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330670#issuecomment-2274492780
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running those reviews; my Linux laptop crashed before it finished with the review script 😅.

I'm a bit surprised to see new failures introduced according to the Linux review pass; I wonder if that's possibly not the correct interpretation of those failures (they are new as of some previous Hydra run but not specifically introduced by this PR).
