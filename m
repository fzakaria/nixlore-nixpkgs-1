From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Wed, 09 Jul 2025 15:58:42 +0000
Message-ID: <423262.c3053187764@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3053187764
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

great insights by all.  i will try them in some time.  

any thoughts on role of tracked branches & local branches?

>  i just `fetch`ed master at `--depth=1 --verbose`, and while it showed `receiving objects: ... 16.29 MiB` but the  `.git/` went from 62 MiB to 106 MiB.  so, a single branch at 1 depth is ~50 MiB in storage.
>
> \- @ me _at https://github.com/NixOS/nixpkgs/pull/410292#issuecomment-3042626169_
