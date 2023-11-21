From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 00:43:52 +0000
Message-ID: <264877.c1820035189@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820035189
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At runtime or at build time? My intention here is to figure out what exactly is being changed here and why, as the original wording of "dependency cycle" implied a very specific thing that is clearly not taking place here.

It is is both the run and build time closure of webengine that is affected. The library is not legitimately needed by the buildtime at all, but ends up in the runtime closure regardless.
