From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Proxies to Bypass Censorship
Date: Thu, 29 Jan 2026 19:28:08 +0000
Message-ID: <287770.c3819824517@nixpkgs.nixlore.dev>
In-Reply-To: <287770@nixpkgs.nixlore.dev>
References: <287770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287770#issuecomment-3819824517
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I should mention here or create a new issue, but sing-box will add naiveproxy outbound support in v1.13 by integrating libcronet. I have managed (almost vibed) to build it following gn flags form [cmd_build.go](https://github.com/SagerNet/cronet-go/blob/main/cmd/build-naive/cmd_build.go).

Here is my libcronet package definition, fell free to take it or modify if you need:
[packages/libcronet-naive/default.nix](https://github.com/KiruyaMomochi/nix/blob/main/packages/libcronet-naive/default.nix)
