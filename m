From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 00:42:54 +0000
Message-ID: <300028.c2027848223@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027848223
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it was in nixpkgs?

The source tarball seems to be affected, but the resulting binary doesn't seem to contain the respective exploit code. At least on my machine, I can't find the signature from the openwall report in my liblzma binaries.

Either way, information seems to be too scattered right now to say anything for certain. But given that, with currently available information, we don't seem to be at immediate risk, perhaps it'd be better to let the dust settle and take according measures once we have a clear picture.
