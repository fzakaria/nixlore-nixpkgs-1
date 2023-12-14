From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud28: init at 28.0.0, nextcloud27: 27.1.4 -> 27.1.5, nextcloud26: 26.0.9 -> 26.0.10
Date: Thu, 14 Dec 2023 17:29:44 +0000
Message-ID: <273858.r1782324796@nixpkgs.nixlore.dev>
In-Reply-To: <273858@nixpkgs.nixlore.dev>
References: <273858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273858#pullrequestreview-1782324796
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just pushed a few minor changes:
* Updates to docs & release-notes
* update bookmarks app to latest patch-release since the former one was actually broken with nc28
* minor cleanups to the nextcloud module (see the commit message for a detailed explanation)

It seems to work fine for me so far.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
