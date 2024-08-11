From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] gnome: Move more packages to top-level
Date: Sun, 11 Aug 2024 21:46:09 +0000
Message-ID: <333917.c2282899686@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917#issuecomment-2282899686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, only last few stragglers remain in the scope:

- functions like `updateScript` and `_gdkPixbufCacheBuilder_DO_NOT_USE` since those do not fit to `by-name`
- the directories with multiple packages – not sure how to handle them with `by-name`
- their reverse dependencies
