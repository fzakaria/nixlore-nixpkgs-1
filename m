From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Tue, 28 May 2024 04:05:04 +0000
Message-ID: <315214.c2134307949@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2134307949
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on my other arch computer and I get the same failure.

However, on my fedora 39 machine, it succeeds.

But perhaps more concerning is that our github actions built binaries are failing too: https://github.com/bpftrace/bpftrace/blob/master/INSTALL.md#appimage-install

The workflow that builds it is here: https://github.com/bpftrace/bpftrace/blob/master/.github/workflows/binary.yml

I think default GHA runners use ubuntu, so that is very odd.
