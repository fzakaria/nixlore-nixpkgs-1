From: "fladenbrotic" <fladenbrotic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digiKam can't find exiftool
Date: Wed, 18 Dec 2024 06:37:24 +0000
Message-ID: <332561.c2550475619@nixpkgs.nixlore.dev>
In-Reply-To: <332561@nixpkgs.nixlore.dev>
References: <332561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332561#issuecomment-2550475619
X-GitHub-Login: fladenbrotic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I encountered the same problem in digikam 8.5.0. How can I solve it?

In my case the exiftool was indeed not installed.
in case of Debian you need to do 
`sudo apt install libimage-exiftool-perl`
