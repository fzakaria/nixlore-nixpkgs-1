From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.bash-kernel: rename from bash_kernel
Date: Wed, 17 Apr 2024 00:36:46 +0000
Message-ID: <266657.c2060119814@nixpkgs.nixlore.dev>
In-Reply-To: <266657@nixpkgs.nixlore.dev>
References: <266657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266657#issuecomment-2060119814
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I have a question here -- 

Is there a reason this PR removed the patch `https://patch-diff.githubusercontent.com/raw/takluyver/bash_kernel/pull/69.diff` ?

I see that some other patch was applied to the same area. (And there might have been some upstream changes there too.) But I'm experiencing a breaking with this package and I think it's because that patch was removed.
