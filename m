From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `man` page of `GNU parallel`
Date: Tue, 12 Dec 2023 15:01:46 +0000
Message-ID: <273650.c1852210018@nixpkgs.nixlore.dev>
In-Reply-To: <273650@nixpkgs.nixlore.dev>
References: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650#issuecomment-1852210018
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry that I had a wrong description in my situration.
I tested putting `parallel` in `environment.systemPackages`, which install manpage just fine.
But I use `parallel-full` / `(parallel-full.override { willCite = true; })` instead, which does not install the manpage.
In this case, `parallel.man` is working for me.
