From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sat, 06 Jul 2024 17:48:41 +0000
Message-ID: <300512.c2211831062@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2211831062
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a current NixOS unstable (9f4128e00b0ae8ec65918efeba59db998750ead6) in a rootless podman container with nixpkgs also at 9f4128e00b0ae8ec65918efeba59db998750ead6 I still get `f: Cannot restore extended attributes on this file system.: Unknown error -1` for `test_option_fflags` in `fflags_nofflags` and `nofflags_fflags` for the `bsdtar_test` and that seems to not be flaky.
