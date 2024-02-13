From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: set `meta.mainProgram` and `ozone` platform hints
Date: Tue, 13 Feb 2024 10:56:51 +0000
Message-ID: <287462.c1941196890@nixpkgs.nixlore.dev>
In-Reply-To: <287462@nixpkgs.nixlore.dev>
References: <287462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287462#issuecomment-1941196890
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see this in the build log: substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/bjqpql8rsgmlzzj53lbdilgns06956rj-cider-1.6.2/share/applications/cider.desktop')

May as well address that now too.
