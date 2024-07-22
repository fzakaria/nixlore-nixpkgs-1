From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 08:03:29 +0000
Message-ID: <328272.c2242335584@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2242335584
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing and compared the space requirements of the non-pretty and pretty versions.

I found that pretty printing will add around 1.6MB to the uncompressed repository size. (The r-modules directory went from 5376kB to 6868kB)

If we look at the compressed nixpkgs tarball's size, it increased by 52kB (42732kB to 42784kB).

This is probably still acceptable, just wanted to share it, in case it might be an issue.
