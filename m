From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo: fails to compile shader on vulkan
Date: Sun, 01 Jun 2025 02:19:13 +0000
Message-ID: <412382.c2926295668@nixpkgs.nixlore.dev>
In-Reply-To: <412382@nixpkgs.nixlore.dev>
References: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382#issuecomment-2926295668
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up patching libplacebo to revert just https://github.com/haasn/libplacebo/commit/4c6d99edee23284f93b07f0f045cd660327465eb, and mpv works fine.
