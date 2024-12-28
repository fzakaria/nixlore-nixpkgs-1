From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Sat, 28 Dec 2024 12:16:53 +0000
Message-ID: <368672.c2564311172@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2564311172
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi: be aware that the merged staging next bumped gcc13 to gcc14. If i saw it correctly when trying to address it at https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2558746557 the failure was then building the stage1 compiler (which is compiled by gcc).

https://github.com/NixOS/nixpkgs/pull/367695 does an overall bump and with that the observed error was not existing for me.
So possibly a good invest is to work on those improvements if there is none super into the old version
