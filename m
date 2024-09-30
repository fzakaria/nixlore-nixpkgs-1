From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Mon, 30 Sep 2024 10:18:52 +0000
Message-ID: <345381.c2382713132@nixpkgs.nixlore.dev>
In-Reply-To: <345381@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#issuecomment-2382713132
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdvdcss is also used by libdvdread (both hosted by the VideoLAN project these days). It is widely used in vlc, mpv and various other players and tools.

> Drop cdrtools since it is non-redistributable due to license issues and brasero is used as a lib for example by rythmbox.

libdvdcss is gpl2, which is redistributable. I don't think you're referring to license issues, but legal issues.
https://www.videolan.org/legal.html has a section about libdvdcss and libaacs.

nixpkgs provides recipes for building vlc, mpv and everything underneath, but it's up to the user to configure their system in a way that adds such components.
