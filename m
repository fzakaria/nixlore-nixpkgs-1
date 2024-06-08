From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] v8: mark vulnerable, move dependents to `nodejs.libv8`
Date: Sat, 08 Jun 2024 18:03:06 +0000
Message-ID: <315851.r2105897114@nixpkgs.nixlore.dev>
In-Reply-To: <315851@nixpkgs.nixlore.dev>
References: <315851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315851#pullrequestreview-2105897114
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good! Actually I'm thinking whether we should just remove the `v8` package altogether?

I also added a backport label to at least 24.05, feel free to remove in case you think that's wrong.

Reviewed-by: leona-ya <leona-ya@users.noreply.github.com>
