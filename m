From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 10.03.1 -> 10.04.0
Date: Thu, 19 Sep 2024 03:18:19 +0000
Message-ID: <342803.c2359894621@nixpkgs.nixlore.dev>
In-Reply-To: <342803@nixpkgs.nixlore.dev>
References: <342803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342803#issuecomment-2359894621
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick PR!

I rebased onto master and built `[ gimp inkscape foomatic-db pdf2odt imagemagick ]` on `x86_64`. `ghostscript.tests` seems fine.

`incscape.tests` also passes, but the logs indicate that the test itself is broken. That should not block this fix tho.
