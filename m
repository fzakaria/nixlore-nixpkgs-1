From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 04 May 2025 21:58:37 +0000
Message-ID: <400734.c2849461888@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2849461888
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`full_ld_suffixes` is only used when [searching $PATH](https://github.com/gcc-mirror/gcc/blob/fceb6022798b587c9111d0241aaff72602dcd626/gcc/collect2.cc#L1110).
