From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gimp-with-plugins
Date: Tue, 12 Mar 2024 13:11:56 +0000
Message-ID: <295161.c1991621308@nixpkgs.nixlore.dev>
In-Reply-To: <295161@nixpkgs.nixlore.dev>
References: <295161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295161#issuecomment-1991621308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yuck, we should not allow vendoring ffmpeg. We should probably `--disable-libavformat` like Fedora [was doing](https://src.fedoraproject.org/rpms/gimp-gap/blob/b870d959417a8d2a9d5770a818317e620a09b416/f/gimp-gap.spec#_60).

Or maybe just remove gap since it is [dead upstream](https://gitlab.gnome.org/Archive/gimp-gap) and will likely break with upcoming GIMP 3.
