From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Slow dynamic linker resolution of shared libraries
Date: Mon, 23 Dec 2024 16:59:28 +0000
Message-ID: <367683.c2560030250@nixpkgs.nixlore.dev>
In-Reply-To: <367683@nixpkgs.nixlore.dev>
References: <367683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367683#issuecomment-2560030250
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, something like `patchelf --replace-needed libc.so.6 --replace-needed libc.so.6 ${glibc}/lib/libc.so.6 exe` may work better.
