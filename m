From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Tue, 07 May 2024 10:05:13 +0000
Message-ID: <305278.c2097929637@nixpkgs.nixlore.dev>
In-Reply-To: <305278@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#issuecomment-2097929637
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently, it outright crashes if /etc/tlp.d does not yet exist as a directory.

This is logically correct, but it is better to mention it in `longDescription`.

> the changes made in tlpui do persist even after uninstalling tlpui

This is also acceptable.

By the way, I'd recommend always adding new module after package, in two separate PRs, to improve the efficiency of reviewing.
