From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-bin: do an unattended instead of a scripted install
Date: Fri, 01 Nov 2024 16:36:57 +0000
Message-ID: <352609.c2452191224@nixpkgs.nixlore.dev>
In-Reply-To: <352609@nixpkgs.nixlore.dev>
References: <352609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352609#issuecomment-2452191224
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skeuchel Thanks for fixing this! Btw, we can probably do `unzip` instead of running the installer, because it's just a self-extracting ZIP. The only thing needed would be to fix the file permissions afterwards. Binaries are not executable otherwise.
