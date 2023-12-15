From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: init at unstable-2023-12-08
Date: Fri, 15 Dec 2023 00:31:52 +0000
Message-ID: <273386.r1782962048@nixpkgs.nixlore.dev>
In-Reply-To: <273386@nixpkgs.nixlore.dev>
References: <273386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273386#pullrequestreview-1782962048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 273386` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xdg-terminal-exec

The only non-posix executable i can see being called is `md5sum` from coreutils, which is also available in busybox.

Works with lxterminal, LGTM!

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
