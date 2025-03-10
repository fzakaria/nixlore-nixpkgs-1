From: "Wunst" <Wunst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-npm-package, import-npm-lock: fix hooks with node-gyp
Date: Mon, 10 Mar 2025 16:16:26 +0000
Message-ID: <388403.c2711128925@nixpkgs.nixlore.dev>
In-Reply-To: <388403@nixpkgs.nixlore.dev>
References: <388403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388403#issuecomment-2711128925
X-GitHub-Login: Wunst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been able to run `review` as my machine has "only" 16 gigs of RAM + 8 gigs zramSwap and soft locked after building ~1000 packages. So putting this out for review, someone else may want to check this.
This did fix a personal NodeJS project build (using `importNpmLock`) with `sqlite3` for me.
