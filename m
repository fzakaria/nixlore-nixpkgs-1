From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnomeExtensions.flypie
Date: Tue, 19 Dec 2023 22:29:19 +0000
Message-ID: <273655.c1863560982@nixpkgs.nixlore.dev>
In-Reply-To: <273655@nixpkgs.nixlore.dev>
References: <273655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273655#issuecomment-1863560982
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I note that if I install fly-pie by `nix-shell -p`, I can retrieve it. If I install it by flakes, I cannot. How can we make fly-pie available also by flakes?

In my flake configuration I'm using 23.11 repo version.
