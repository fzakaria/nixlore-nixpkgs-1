From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 13:32:17 +0000
Message-ID: <296581.c2016811382@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2016811382
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah parallel is best, though I am also sympathetic to

- it is easy to miss one piece
-  by the time all the pieces are reviewed in isolation, the put-back-together thing doesn't work for some reason again.

I suppose we should try parallel to start, in dependency order (e.g. hopefully we can use the cross stuff to verify that we are making incremental process).
