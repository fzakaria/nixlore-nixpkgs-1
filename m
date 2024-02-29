From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reptyr
Date: Thu, 29 Feb 2024 13:59:09 +0000
Message-ID: <292299.c1971204610@nixpkgs.nixlore.dev>
In-Reply-To: <292299@nixpkgs.nixlore.dev>
References: <292299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292299#issuecomment-1971204610
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm works for me… ah I have `/proc/sys/kernel/yama/ptrace_scope` as `0`. 

Well dunno, what we want, just kill the tests I guess?
