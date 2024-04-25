From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: Raise individual test timeout to 240 seconds
Date: Thu, 25 Apr 2024 12:33:04 +0000
Message-ID: <295970.c2077074441@nixpkgs.nixlore.dev>
In-Reply-To: <295970@nixpkgs.nixlore.dev>
References: <295970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295970#issuecomment-2077074441
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixed the test timeout for me on a Xeon 5222 (so not exactly ancient 2005 hardware…).
```
33/33 tolerance-test                OK             129.95s
```
Might be because I'm building from `pkgsStatic`, maybe my hypervisor is misconfigured. Who knows…
