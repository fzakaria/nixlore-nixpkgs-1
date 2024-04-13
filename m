From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Sat, 13 Apr 2024 12:53:15 +0000
Message-ID: <298662.c2053638600@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2053638600
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I could find, there's no way to configure NSS so that libbeidpkcs11.so gets picked up by e.g. chrome but not by steamwebhelper. The sandbox is not really relevant here, NSS runs outside of the sandbox anyway.
