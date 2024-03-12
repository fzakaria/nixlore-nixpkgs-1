From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Proxies to Bypass Censorship
Date: Tue, 12 Mar 2024 16:05:33 +0000
Message-ID: <287770.c1992015970@nixpkgs.nixlore.dev>
In-Reply-To: <287770@nixpkgs.nixlore.dev>
References: <287770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287770#issuecomment-1992015970
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have considered adding naiveproxy for a long time, but I haven't figured out how to do it properly.

My implementation is basically a copy-paste of chromium/common.nix. While it works for my own purpose, it may not suitable to be contributed directly to nixpkgs.

To add it to nixpkgs, I'm not sure if I should depend on chromium packages, or create a fully independent implementation.
