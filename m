From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: remove TZ environment variable due to timezone bug
Date: Fri, 22 Mar 2024 19:06:47 +0000
Message-ID: <298131.r1955575107@nixpkgs.nixlore.dev>
In-Reply-To: <298131@nixpkgs.nixlore.dev>
References: <298131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298131#pullrequestreview-1955575107
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

(that won't work either, but maybe the bot'll respond this time)

this solves the problem, at least for me. at some point I'd like to check whether steam itself still requires the `$TZ` workaround, but this seems fine in the meantime.

Result of `nixpkgs-review pr 298131` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xivlauncher

Reviewed-by: keysmashes <keysmashes@users.noreply.github.com>
