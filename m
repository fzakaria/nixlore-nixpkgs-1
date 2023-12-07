From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: fix darwin builds
Date: Thu, 07 Dec 2023 21:22:30 +0000
Message-ID: <272716.c1846132132@nixpkgs.nixlore.dev>
In-Reply-To: <272716@nixpkgs.nixlore.dev>
References: <272716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272716#issuecomment-1846132132
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another issue on darwin (both x86_64 and aarch64) as can be seen here: https://logs.ofborg.org/?key=nixos/nixpkgs.272548&attempt_id=8f5f1aaa-a3f7-4292-a194-57f85c49959a

But this fix addresses the build issue on x86_64, so I am merging it.
