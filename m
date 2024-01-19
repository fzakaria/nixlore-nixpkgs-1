From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus Lite Missing Dependency
Date: Fri, 19 Jan 2024 22:55:09 +0000
Message-ID: <281402.c1901258703@nixpkgs.nixlore.dev>
In-Reply-To: <281402@nixpkgs.nixlore.dev>
References: <281402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281402#issuecomment-1901258703
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIR, `quartus` itself sets `$LD_LIBRARY_PATH` which breaks web-browsers it spawns from the host OS later on.

https://github.com/NixOS/nixpkgs/pull/280121#issuecomment-1885766140 might help.
