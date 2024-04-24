From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s390x statically linked binaries terminate with segmentation fault
Date: Wed, 24 Apr 2024 11:53:34 +0000
Message-ID: <306473.c2074767348@nixpkgs.nixlore.dev>
In-Reply-To: <306473@nixpkgs.nixlore.dev>
References: <306473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306473#issuecomment-2074767348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you perhaps compile everything with debug symbols and get a backtrace? May help to identify the cause.

That being said, I'm pretty sure that s390 isn't a supported architecture here. Would you mind trying to reproduce the issue with a different glibc package? A quick google search shows that there seem to be Fedora RPMs: https://rpmfind.net/linux/rpm2html/search.php?query=glibc(s390-64)
Because I'd prefer in this case to have it checked that we don't have an upstream bug, but something related to our packaging.
