From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Sun, 21 Apr 2024 11:10:49 +0000
Message-ID: <304751.c2068005781@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2068005781
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you Google the problem, you see some posts for Fedora and Arch asking about aarch64 ffmpeg. Some of those posts had a solution in February last year, but that solution no longer works.

Do you have any more info on the solution not working? I managed to extract `libffmpeg.so` from the snap following the instructions here: 
https://discussion.fedoraproject.org/t/ffmpeg-support-for-chromium-browsers-on-aarch64/85306

The x86 download worked, but I have no way of testing it on aarch64.

There is also the [vivaldi-codecs-ffmpeg-extra-bin package on AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=vivaldi-codecs-ffmpeg-extra-bin) which extracts `libffmpeg.so` from the ubuntu deb files for the various architectures.
