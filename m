From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Fri, 27 Jun 2025 11:43:45 +0000
Message-ID: <417221.c3012719670@nixpkgs.nixlore.dev>
In-Reply-To: <417221@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#issuecomment-3012719670
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is both a mysql test and a nonmysql one, the mysql one fails on master (for me) while both currenly fail on this PR. _(i hope https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2167241941 is not the reason)_

As such i don't consider the mysql test being broken a regression
