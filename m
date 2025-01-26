From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Sun, 26 Jan 2025 22:32:32 +0000
Message-ID: <374656.c2614617385@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#issuecomment-2614617385
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most people don't have particularly large host files. IIRC, it typically contains just the loopback address. It's really just for hostfile based blocking or caching that these lists can get quite large.
