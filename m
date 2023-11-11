From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Sat, 11 Nov 2023 17:22:31 +0000
Message-ID: <266355.c1806870388@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806870388
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is very interesting, hadn't got that far in to it myself. 

Span up a Fedora 39 VM earlier and the issue isn't there, however one thing I noted was that distro has flrig 2.0.03 rather than 2.0.04.

Might be worth posting about this to the hamlib-devel and fldigi-devel lists as it is clearly an issue in how those packages are talking to each other.
