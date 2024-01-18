From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.rasterio: 1.3.9 -> 4"
Date: Thu, 18 Jan 2024 11:21:41 +0000
Message-ID: <281747.c1898291256@nixpkgs.nixlore.dev>
In-Reply-To: <281747@nixpkgs.nixlore.dev>
References: <281747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281747#issuecomment-1898291256
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes sorry I didn't reply to "review" portion of your comment.

maybe @mweinelt can answer how python-updates PR notify people.

as for this PR, without  `passthru.skipBulkUpdate = true` update **will** happen again.

you can disable bulk updates and rely on ryan bot, or manually updating package, but I am hoping we can resolve it by then
