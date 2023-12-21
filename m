From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: ensure latest plugins are used
Date: Thu, 21 Dec 2023 00:52:30 +0000
Message-ID: <275520.c1865327779@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520#issuecomment-1865327779
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I also only have plugin filenames rather than absolute paths in my config like @ajs124 and it just works.

As far as I can see my config is from 2010 and created on another Linux distribution. I just tested loading a new plugin and it does indeed add it with an absolute path on NixOS. I wonder if I really didn't mess with plugins in claws-mail since I use NixOS though, since I started with NixOS in 2015 and have never gone back. :face_with_spiral_eyes:
