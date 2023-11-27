From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd package rewrite
Date: Mon, 27 Nov 2023 12:10:36 +0000
Message-ID: <269620.c1827712872@nixpkgs.nixlore.dev>
In-Reply-To: <269620@nixpkgs.nixlore.dev>
References: <269620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269620#issuecomment-1827712872
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current code is not good.

I think we all agree the packaging is a bit of a mess so I am happy you're improving it.  It's not a good excuse to bypass review though. It's actually better to get review in that case so we all know what changed and what the impact for is for maintenance. :).

Review would also have caught the accidental merge to `master` (Systemd changes must always go to `staging`)

So yeh. Feel free to re-open this PR.
