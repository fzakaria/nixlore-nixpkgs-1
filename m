From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 20 Jul 2025 09:02:03 +0000
Message-ID: <421115.c3094372798@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3094372798
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that `gcc` defaulted to `-std=gnu17`. `-std=c99` will disable GNU extensions and might unintentionally disable linux-specific features that would normally auto-detect just fine.
