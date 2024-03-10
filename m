From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gimpPlugins.gap
Date: Sun, 10 Mar 2024 11:38:57 +0000
Message-ID: <294707.c1987196004@nixpkgs.nixlore.dev>
In-Reply-To: <294707@nixpkgs.nixlore.dev>
References: <294707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294707#issuecomment-1987196004
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like gimp-gap is abandoned? There is no newer version on ftp.gimp.org, it seems to be archived on [GNOME GitLab](https://gitlab.gnome.org/Archive/gimp-gap), and it ships a 13-year-old version of ffmpeg (version 0.5) and if I just look at https://ffmpeg.org/security.html I get the feeling that this software is not in a good state to be shipped in the first place.
