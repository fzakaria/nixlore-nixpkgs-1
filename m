From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Wed, 15 May 2024 18:51:24 +0000
Message-ID: <311760.c2113239056@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#issuecomment-2113239056
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

horrifyingly enough, in the autoconf code which is THIS old, some of the invocations of uname for some operating systems look it up via PATH and some hardcode /usr/bin/uname.

edit: not actually sure anymore if the oldness has anything to do with it. I have vague memory of this mattering for many other packages.
