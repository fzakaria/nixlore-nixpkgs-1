From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint3: 3.0.1 -> 3.1.2, import C99 compliance patch
Date: Wed, 01 Jan 2025 16:24:05 +0000
Message-ID: <369978.c2567068860@nixpkgs.nixlore.dev>
In-Reply-To: <369978@nixpkgs.nixlore.dev>
References: <369978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369978#issuecomment-2567068860
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, but that one has `--disable-debug`, and the configure bug requires debugging enabled (the default) and `--with-ntl`. Should we really be shipping FLINT with debugging enabled by default?
