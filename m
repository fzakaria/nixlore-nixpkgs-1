From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modprobed-db: init at 2.46
Date: Sun, 14 Jan 2024 00:04:47 +0000
Message-ID: <280831.r1820120352@nixpkgs.nixlore.dev>
In-Reply-To: <280831@nixpkgs.nixlore.dev>
References: <280831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280831#pullrequestreview-1820120352
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you want to set `PREFIX` to `$out` it has to be done this way

Though frankly I think the previous code made more sense, DESTDIR is where you're installing to, and PREFIX is usually set to /usr or /usr/local on other distros. Semantically it is messier to set `PREFIX` to `$out` imo
