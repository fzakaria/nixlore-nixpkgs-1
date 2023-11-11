From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Sat, 11 Nov 2023 22:14:49 +0000
Message-ID: <265964.c1806930620@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1806930620
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that doesn't always make sense though, because you can also do `difference ./. (difference ./foo ./foo/bar)`, where `./foo/bar` would be included in the end and so has to exist.

Maybe the check for files existing could be pushed further down generally though, I'll look into that.
