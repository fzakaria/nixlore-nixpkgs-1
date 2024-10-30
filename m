From: "mfiumara" <mfiumara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Wed, 30 Oct 2024 15:57:45 +0000
Message-ID: <303651.c2447631352@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2447631352
X-GitHub-Login: mfiumara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have the same problem. For me this issue is resolved by just using gcc-arm-embedded-10: This does not have any python dependencies.

IMO the solution should be to remove the python dependency altogether from gcc-arm-embedded if it is not required.
