From: "GrahamLees" <GrahamLees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Wed, 01 Oct 2025 08:04:29 +0000
Message-ID: <274129.c3355206285@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-3355206285
X-GitHub-Login: GrahamLees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with a new install of Debian 13 GNOME DE (v48). Perhaps move this to a new issue if you prefer.
I made a fresh install of Debian 13 and then installed Extension Manager followed by desktop icons NG (DING) (version 80) I also then installed `gir1.2-gnomedesktop-3.0 package` as advised in the comments by the Author using `sudo apt install` in terminal. As with my Debian 12 instance, I turned the extension on selecting *Show external drives in the desktop*.
I mounted shares from a Synology NAS in /etc/fstab (checking that they were indeed mounted with the `mount -av` command). However, whilst this has worked consistently on Debian 12 (and Ubuntu 22.04LTS instances) no share folders are present on the Debian 13 instance and I have not observed any messages indicating an issue. The version of the extension on Debian 12 is 63.
Have I missed a vital step here to get this extension to work as it has previously?
