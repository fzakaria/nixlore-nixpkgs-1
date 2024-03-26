From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Tue, 26 Mar 2024 16:54:16 +0000
Message-ID: <298662.c2020978760@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2020978760
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand how Steam discovers this path then.

A quick hack could be to use an extraBwrapArg to mount a tmpfs at `/run/current-system/sw/lib/`. Could you try that?
