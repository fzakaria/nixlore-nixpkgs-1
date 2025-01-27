From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digiKam can't find exiftool
Date: Mon, 27 Jan 2025 16:25:16 +0000
Message-ID: <332561.c2616275492@nixpkgs.nixlore.dev>
In-Reply-To: <332561@nixpkgs.nixlore.dev>
References: <332561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332561#issuecomment-2616275492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have very recently also encountered the same issue in 8.5.0 on Ubuntu 24.04.01 LTS.

I have installed digital via APT and can confirm that libimage-exiftool-perl is indeed installed.

However, when I start digiKam, the program cannot find exiftool binary even though upon searching for exiftool, the system confirms it is indeed present under /usr/lib/exiftool.
