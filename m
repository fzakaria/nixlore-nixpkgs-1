From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.jdk8
Date: Wed, 03 Apr 2024 21:31:46 +0000
Message-ID: <281618.c2035631894@nixpkgs.nixlore.dev>
In-Reply-To: <281618@nixpkgs.nixlore.dev>
References: <281618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281618#issuecomment-2035631894
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After patch. Now errors with:

> /build/source/hotspot/agent/src/os/linux/proc_service.h:29:10: fatal error: thread_db.h: No such file or directory

But then, there are more patches here:
https://git.alpinelinux.org/aports/tree/community/openjdk8
