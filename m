From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.05] google-chrome: 127.0.6533.72 -> 127.0.6533.88
Date: Thu, 01 Aug 2024 09:36:04 +0000
Message-ID: <331485.c2262596493@nixpkgs.nixlore.dev>
In-Reply-To: <331485@nixpkgs.nixlore.dev>
References: <331485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331485#issuecomment-2262596493
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I had to add a couple of commits here to revert some tree-wide changes (`speechd`/`gnome.adwaita-icon-theme`) that have happened on `unstable`. Looking at the cherry-pick action that failed, I think we're still good.
