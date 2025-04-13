From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sun, 13 Apr 2025 18:31:23 +0000
Message-ID: <392992.c2800067805@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2800067805
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild. Seems the `rtkit` _was_ the issue, but it seems odd it showed up now when it did, but the unexpected time killing might explain why it looks like different parts failed to load. @eyJhb excellent detective work tracking this down—I don’t think I would have been able to.
