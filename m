From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstar: fstarlib / fstar.lib not being installed anymore
Date: Thu, 21 Dec 2023 20:13:12 +0000
Message-ID: <275866.c1866876258@nixpkgs.nixlore.dev>
In-Reply-To: <275866@nixpkgs.nixlore.dev>
References: <275866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275866#issuecomment-1866876258
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the library is actually being installed, but not in its standard location.

Please see #275889 for a potential fix.
