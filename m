From: "mfiumara" <mfiumara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Wed, 30 Oct 2024 16:42:31 +0000
Message-ID: <303651.c2447766668@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2447766668
X-GitHub-Login: mfiumara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what if one needs python support? (I do)

It makes sense if the package would build the same version as what arm-none-eabi-gdb-py is built for. So it seems python3.8.
