From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: grub-locales are not versioned upstream
Date: Wed, 25 Oct 2023 12:53:54 +0000
Message-ID: <263095.c1779212488@nixpkgs.nixlore.dev>
In-Reply-To: <263095@nixpkgs.nixlore.dev>
References: <263095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263095#issuecomment-1779212488
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the options would be to request grub upstream to commit locales file to the source tree. It feels natural as locales are dependent on a particular source release.

I suspect they'll just tell us to use the release tarballs.

Perhaps we should indeed get the translation files from the 'nearest' release tarball (but still keep building the main program from VCS), like you suggested on matrix. Unfortunately we're currently on 2.12-rc1 and there's no release tarball for that.
