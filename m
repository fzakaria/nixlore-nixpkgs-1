From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Mon, 01 Apr 2024 18:58:04 +0000
Message-ID: <300070.c2030361142@nixpkgs.nixlore.dev>
In-Reply-To: <300070@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#issuecomment-2030361142
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like how `lib` needs to be adjusted for this. That doesn't feel right to me. Why can't we use the regular `emulator` function on `pkgsStatic`?
