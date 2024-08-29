From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 09:23:38 +0000
Message-ID: <338080.c2317131584@nixpkgs.nixlore.dev>
In-Reply-To: <338080@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080#issuecomment-2317131584
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilaumjd there was some work going on re Swift 5.9 - https://github.com/NixOS/nixpkgs/pull/256956 - but it might take some time before that happens.

Have you tried adding `curl` as build input and using `autoPatchElfHook` on the Linux binary?
