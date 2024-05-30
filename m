From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 14:43:40 +0000
Message-ID: <315857.c2139760324@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857#issuecomment-2139760324
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say, I mean for things to be experimental because I intend to make breaking changes. It's quite simple. I caused this breaking change, and I have further changes to the format in https://github.com/NixOS/nix/pull/9995, and probably more after that. Per the issue through, the JSON guidelines need to be further fleshed out, and this (and other interfaces) need to be brought into compliance.

The unstable interface of Nix grew much faster than our ability to maintain it, or make it adequate quality. It's a hard problem to solve without a more developer hours.
