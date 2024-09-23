From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stub-ld does not throw `ENOENT` like missing ld.so
Date: Mon, 23 Sep 2024 23:15:39 +0000
Message-ID: <344080.c2369745332@nixpkgs.nixlore.dev>
In-Reply-To: <344080@nixpkgs.nixlore.dev>
References: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080#issuecomment-2369745332
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof. I was afraid there'd be a fringe case incompatibility like this. Unfortunately I'm not really knowledgeable enough about the details of how `execve` actually interacts with `ld.so` to know how to fix it. Or if it's even possible.

If a normal `ld.so` is capable of triggering that error condition, then it should certainly be possible to make the stub do so as well, in theory. Are we certain that it can?
