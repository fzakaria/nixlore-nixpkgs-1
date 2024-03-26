From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Tue, 26 Mar 2024 12:40:03 +0000
Message-ID: <298662.c2020323315@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2020323315
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll first have to figure out how it even gets discovered by steam because that path is never explicitly passed to it AFAICT.

What's your `LD_LIBRARY_PATH` in the system and inside `steam-run`?
