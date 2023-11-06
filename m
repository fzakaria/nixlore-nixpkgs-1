From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH
Date: Mon, 06 Nov 2023 23:30:49 +0000
Message-ID: <263378.c1797029854@nixpkgs.nixlore.dev>
In-Reply-To: <263378@nixpkgs.nixlore.dev>
References: <263378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263378#issuecomment-1797029854
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/265476 - an example of a regression due to this change

Maybe we still want to backport as https://github.com/NixOS/nixpkgs/issues/262080 is *really* annoying but I don't think I'm the right person to make a decision like that.
