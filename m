From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-01-11
Date: Sun, 12 Jan 2025 11:19:13 +0000
Message-ID: <373041.c2585692384@nixpkgs.nixlore.dev>
In-Reply-To: <373041@nixpkgs.nixlore.dev>
References: <373041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373041#issuecomment-2585692384
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. I've noticed that the number of rebuilds for xanmod is always big (`501-1000`), but we're merging to master instead of staging. I assume this is fine, but I'm wondering about the reason. Is it because the rebuilt packages are just kernel modules?

Kernels need to be pushed to master because of potential security fixes.
