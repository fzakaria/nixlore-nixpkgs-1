From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 17:01:39 +0000
Message-ID: <339281.c2327019151@nixpkgs.nixlore.dev>
In-Reply-To: <339281@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#issuecomment-2327019151
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine to close mine in favor of #331167, sind it catches a bunch of cases I missed (like `pkgs/servers/clickhouse/default.nix`).
The only thing my PR has over @mmlb theirs is the automatic symlinks for backwards compatibility.
