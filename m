From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 20:03:11 +0000
Message-ID: <330471.c2254241193@nixpkgs.nixlore.dev>
In-Reply-To: <330471@nixpkgs.nixlore.dev>
References: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471#issuecomment-2254241193
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever you need to overwrite some cli arguments and those arguments contain spaces.
E.g. of arguments that could contain spaces are space-delimited lists or shell commands.
