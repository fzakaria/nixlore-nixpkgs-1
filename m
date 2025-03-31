From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goocanvas: unbreak GCC 14, modernize
Date: Mon, 31 Mar 2025 00:39:00 +0000
Message-ID: <394462.c2764845226@nixpkgs.nixlore.dev>
In-Reply-To: <394462@nixpkgs.nixlore.dev>
References: <394462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394462#issuecomment-2764845226
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah it succeeds on darwin, but fails on linux.
Can you try env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion -Wno-error=implicit-function-declaration"; instead?

I'm pretty sure the correct flag would be `incompatible-pointer-types`, but neither that nor `implicit-function-declaration` fixes it :(
