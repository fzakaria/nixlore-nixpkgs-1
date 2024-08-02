From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv vaapi support
Date: Fri, 02 Aug 2024 21:38:42 +0000
Message-ID: <331756.c2266175901@nixpkgs.nixlore.dev>
In-Reply-To: <331756@nixpkgs.nixlore.dev>
References: <331756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331756#issuecomment-2266175901
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mpv vaapi support works fine for me. Did you install the drivers? See https://wiki.nixos.org/wiki/Accelerated_Video_Playback.

You can also use https://github.com/NixOS/nixos-hardware if you want to simplify your hardware config. The intel-based profiles will automatically install vaapi drivers.
