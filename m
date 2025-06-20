From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_latest-libre: 19812 -> 19835
Date: Fri, 20 Jun 2025 08:32:52 +0000
Message-ID: <418293.c2990271576@nixpkgs.nixlore.dev>
In-Reply-To: <418293@nixpkgs.nixlore.dev>
References: <418293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418293#issuecomment-2990271576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes the build. I did not attempt to boot the kernel, since I just wanted to see fewer of these build failures being "expected".

You should be able to test this via the kernel-generic test at least fwiw.

But then... how long is this broken now?
I didn't notice (and I'm not sure if @k900 did) and if this was broken for a few months I'm wondering if we should remove it instead because that would be a strong indication of nobody cares about this kernel flavour for me.
