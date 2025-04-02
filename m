From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdigidocpp: drop xercesc and xsd, drop xsd entirely
Date: Wed, 02 Apr 2025 20:31:35 +0000
Message-ID: <395543.c2773663910@nixpkgs.nixlore.dev>
In-Reply-To: <395543@nixpkgs.nixlore.dev>
References: <395543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395543#issuecomment-2773663910
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW `xsd` does get active upstream releases (including one from this year), but they changed build system to `build2` and split it into a bunch of packages and I couldn’t for the life of me get it to build – some issue with `build2`’s `libpkgconf` integration and our build environment. It’s one of the very few things keeping GCC 9 around so I’d be happy to see it updated or dropped.

Ok, so we update the commit messages and wordings a bit, and then this is good to go?
