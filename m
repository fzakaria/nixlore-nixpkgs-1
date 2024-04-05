From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.jdk8
Date: Fri, 05 Apr 2024 13:03:02 +0000
Message-ID: <281618.c2039753949@nixpkgs.nixlore.dev>
In-Reply-To: <281618@nixpkgs.nixlore.dev>
References: <281618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281618#issuecomment-2039753949
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found #85902, which tried to build jdk8 with pkgsStatic - which is also musl. Might be possible to get some inspiration there.
