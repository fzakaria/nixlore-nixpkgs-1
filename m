From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: use the subcommand style for the status command
Date: Thu, 19 Oct 2023 11:17:12 +0000
Message-ID: <261975.r1687392019@nixpkgs.nixlore.dev>
In-Reply-To: <261975@nixpkgs.nixlore.dev>
References: <261975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261975#pullrequestreview-1687392019
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

The syntax change is introduced in [fish 2.5b1 (released January 14, 2017)](https://fishshell.com/docs/current/relnotes.html#fish-2-5b1-released-january-14-2017):

> status accepts subcommands, and should be used like status is-interactive. The old options continue to be supported for the foreseeable future ([#3526](https://github.com/fish-shell/fish-shell/issues/3526)), although only one subcommand or option can be specified at a time.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
