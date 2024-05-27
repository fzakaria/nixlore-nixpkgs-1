From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] boehmgc: disable tests on aarch64-linux
Date: Mon, 27 May 2024 07:02:42 +0000
Message-ID: <314255.c2132781439@nixpkgs.nixlore.dev>
In-Reply-To: <314255@nixpkgs.nixlore.dev>
References: <314255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314255#issuecomment-2132781439
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a huge aarch64-linux rebuild.  It needs staging.

I don't know how the labels by ofBorg happened, as if you look at the [eval link](https://gist.github.com/GrahamcOfBorg/28b3817969d062248a78828ee1c3d214) in the CI box, it clearly shows a huge list of packages to be rebuilt.
