From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Wed, 30 Oct 2024 06:26:50 +0000
Message-ID: <352287.c2445973778@nixpkgs.nixlore.dev>
In-Reply-To: <352287@nixpkgs.nixlore.dev>
References: <352287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352287#issuecomment-2445973778
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only dependency for it seems to be:
```
lib/node_modules/.pnpm/clipboardy@3.0.0/node_modules/clipboardy/fallbacks/linux/xsel
```
which can also get yeeted from non-linux builds.
