From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build anything from nixos-unstable if 'src' is a directory
Date: Mon, 08 Apr 2024 15:25:30 +0000
Message-ID: <302046.c2043050430@nixpkgs.nixlore.dev>
In-Reply-To: <302046@nixpkgs.nixlore.dev>
References: <302046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302046#issuecomment-2043050430
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really know how we'd identify the patch that solves this except through bisecting (which would take a _lot_ of compile time for these kernel updates I think), so I've opened #302588 to backport all current lqx/zen updates to 23.11.

Thanks for that! I had a few minutes to update the kernels. They will also be backported (A thing I actually thought about a couple months ago).
