From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 15:22:57 +0000
Message-ID: <350030.c2425043038@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425043038
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This touches your patch @simonhollingshead

I don't agree that it touches 'my' patch.

That line with "/bin/sh" in it was introduced in 2014 (https://github.com/NixOS/nixpkgs/commit/92f94e901a4c750678c27cb5d0bdfd25706d483e).  I updated the package to a newer upstream version which changed other lines elsewhere in the file (removing a kmod load, removing insertion of a comment, dropping the custom bcache-register script).

I am unsure if you've misread the diff of my change because github highlighting for diff files shows green not only for lines inserted by the commit, but also for all '+' lines in a diff file.

As such, I have no opinion on this change and agree that the maintainer is the correct person to ping.
