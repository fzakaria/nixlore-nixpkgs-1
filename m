From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 19 Aug 2025 13:19:11 +0000
Message-ID: <371092.c3200741888@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3200741888
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like autoconf not liking mlibc's implementation of that function and trying to replace it, but many symbols in mlibc aren't marked weak so the linker throws an error. There's already a workaround for a similar function so it'd be easy to fix
