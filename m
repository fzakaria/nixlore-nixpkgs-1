From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH
Date: Tue, 07 Nov 2023 08:56:23 +0000
Message-ID: <263378.c1798069601@nixpkgs.nixlore.dev>
In-Reply-To: <263378@nixpkgs.nixlore.dev>
References: <263378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263378#issuecomment-1798069601
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixes a breaking regression: https://github.com/NixOS/nixpkgs/issues/262080

I too am uncomfortable but applications should generally not require /lib in LD_LIBRARY_PATH (they should require nothing in it). The one I thought might need it (steam) doesn't.
