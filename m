From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qttools
Date: Sat, 22 Feb 2025 16:19:15 +0000
Message-ID: <383932.c2676288614@nixpkgs.nixlore.dev>
In-Reply-To: <383932@nixpkgs.nixlore.dev>
References: <383932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383932#issuecomment-2676288614
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested again on commit `5337a23804fa`, the build id I got on `libQt6Designer.so.6.8.2` is `5cfa2ae61ac190c9bf3b307134d9cf72fe3986e0`, I'm on `Linux mainframe 6.13.3 #1-NixOS SMP PREEMPT_DYNAMIC Mon Feb 17 10:36:59 UTC 2025 x86_64 GNU/Linux`, same result on another machine `Linux d314df7fbf33 6.1.0-0.deb11.21-amd64 #1 SMP PREEMPT_DYNAMIC Debian 6.1.90-1~bpo11+1 (2024-05-06) x86_64 GNU/Linux`
