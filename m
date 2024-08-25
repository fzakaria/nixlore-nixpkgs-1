From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: disable incompatible hardening options in cpu bit size cross
Date: Sun, 25 Aug 2024 15:33:52 +0000
Message-ID: <335023.c2308898010@nixpkgs.nixlore.dev>
In-Reply-To: <335023@nixpkgs.nixlore.dev>
References: <335023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335023#issuecomment-2308898010
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem here is we have to detect when clang is using the 32 bit or 64 bit triple. I figured it was easier to use lib.systems to help with that and then pulling only the arch out and matching based on that inside cc-wrapper. More feedback on this implementation would be great.
