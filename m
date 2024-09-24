From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Proxies to Bypass Censorship
Date: Tue, 24 Sep 2024 12:36:02 +0000
Message-ID: <287770.c2371150790@nixpkgs.nixlore.dev>
In-Reply-To: <287770@nixpkgs.nixlore.dev>
References: <287770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287770#issuecomment-2371150790
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll give it a try, but it's a bit difficult. I want to avoid using chromium packages.

Hmm... building `naiveproxy` is very complex and requires a specific version of `clang` (chromium-browser-clang, llvmorg-19-init-10646-g084e2b53-57).
