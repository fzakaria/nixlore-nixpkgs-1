From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Fri, 22 Dec 2023 16:34:43 +0000
Message-ID: <275391.r1794705555@nixpkgs.nixlore.dev>
In-Reply-To: <275391@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#pullrequestreview-1794705555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am unable to stream music from this due to: https://github.com/NixOS/nixpkgs/issues/271960
as a workaround need to add glib-networking and libsoup_3, add glib-networking to buildInputs and add libsoup_3 to LD_LIBRARY_PATH.

with the added suggested changes i am able to successfully run and stream:
```console
./result/bin/glide http://archive.org/download/del2001-10-05.flac16/del2001-10-05d1t12.ogg
```
on linux.


though, even with those patches this program seems buggy. seems to like to hang while playing music.
