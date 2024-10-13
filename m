From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grub2
Date: Sun, 13 Oct 2024 16:06:33 +0000
Message-ID: <346264.c2409033621@nixpkgs.nixlore.dev>
In-Reply-To: <346264@nixpkgs.nixlore.dev>
References: <346264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2409033621
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[https://git.savannah.gnu.org/gitweb/?p=gnulib.git&view=view+git+repository](https://git.savannah.gnu.org/gitweb/?p=gnulib.git&view=view+git+repository)

It looks like you can get a snapshot from `https://git.savannah.gnu.org/gitweb/?p=${repo}.git;a=snapshot;h=${rev};sf=tgz`

I made a patch and I'm now trying to test that it actually downloads grub successfully with the same hash. I did not find a nix-build flag that lets me not substitute only one package, so I'm currently building glibc, this will take a while.
