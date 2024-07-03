From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Wed, 03 Jul 2024 15:28:20 +0000
Message-ID: <261736.c2206555796@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#issuecomment-2206555796
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note in case someone has been testing this with hashcat: you'll want to delete both PoCL's **and** hashcat's kernel caches between builds: `~/.cache/pocl/kcache` and `~/.cache/hashcat/kernels`. Otherwise you'll get an error from PoCL complaining about an LLVM version mismatch and a segfault from hashcat.
