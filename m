From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ssg
Date: Thu, 13 Feb 2025 09:37:41 +0000
Message-ID: <381273.c2656029733@nixpkgs.nixlore.dev>
In-Reply-To: <381273@nixpkgs.nixlore.dev>
References: <381273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381273#issuecomment-2656029733
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ReC98 is only tangentially related to the software in the linked flatpak page. What you linked is https://github.com/nmlgc/ssg which is a different project, for a different game series. Please decide which one you want, and adjust the issue accordingly.

Additionally I don't think ReC98 is really packagable. It needs a DOS environment to run ancient, no longer distributed, closed source tools like Borland compilers & assemblers, and the outputs are DOS executables that will only run in special emulators like `dosbox-x` (booting in pc98 mode) or `np2kai`.
