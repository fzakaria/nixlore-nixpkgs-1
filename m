From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Fri, 01 Nov 2024 21:07:41 +0000
Message-ID: <334969.c2452592489@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2452592489
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor would it be unacceptable to use a small program written in C that is compiled and used to perform the test? It would be the fastest way to check for an ELF file of a particular kind while supporting both big and little endian ELF formats and 32 and 64 bit ELF formats.
