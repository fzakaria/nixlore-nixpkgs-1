From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 11:33:36 +0000
Message-ID: <296679.c2003674383@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2003674383
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why do you need an rc build? What happens to this package when ocis goes to release?

5.0.0 has some significant changes and deprecations (see [release notes](https://doc.owncloud.com/ocis_release_notes.html#infinite-scale-5-0-0)). Since the package is just starting out in nixpkgs, I just went with rc. There is still couple months till next NixOS release, so still plenty of time.

All that said, I wouldn't mind changing it to stable release if you think that would be safer call.
