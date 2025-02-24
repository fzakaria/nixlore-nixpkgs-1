From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Mon, 24 Feb 2025 15:31:07 +0000
Message-ID: <384665.c2678819303@nixpkgs.nixlore.dev>
In-Reply-To: <384665@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#issuecomment-2678819303
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought—wouldn't it be better to build this from source? It seems pretty straightforward based on the [PKGBUILD](https://github.com/k4yt3x/video2x/blob/master/packaging/arch/PKGBUILD), and it might be a cleaner approach than distributing a binary version.

Yes, it could be better, but I thought I might have compilation problems.
I've seen many packages using appimage, so I thought it would be ok.

If something important changes in the project, wouldn't it be faster to update it using appimage? Of course this might cause other concerns.
I don't know, I don't have the ability to decide how it should be.

It's enough for me that it works :)
