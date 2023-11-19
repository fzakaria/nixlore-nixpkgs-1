From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clamtk: crashes due to missing icon files
Date: Sun, 19 Nov 2023 21:42:16 +0000
Message-ID: <268203.c1817986548@nixpkgs.nixlore.dev>
In-Reply-To: <268203@nixpkgs.nixlore.dev>
References: <268203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268203#issuecomment-1817986548
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It exits with exit status 2 right after the command `clamtk` being invoked inside the terminal emulator and the error message printed out. No window is shown.

The desktop environment I use is LxQt, which inherently doesn't come with the KDE breeze icons.

The screenshot and the Asciinema cast is updated into the issue description.
