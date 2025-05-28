From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: Fix bind paths
Date: Wed, 28 May 2025 23:19:04 +0000
Message-ID: <409310.c2917825199@nixpkgs.nixlore.dev>
In-Reply-To: <409310@nixpkgs.nixlore.dev>
References: <409310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409310#issuecomment-2917825199
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whatever it's worth, LGTM. I'm all in favor of removing the directory mount logic; it should make #407768 much simpler as I can simply set the option read-write with a note about adding a `ReadWritePath`(/`BindPath`? Not exactly sure what the difference is, they seem to be functionally and technically identical), no need to worry about a separate database folder as my PR currently recommends. I'll rebase #407768 once this is merged.
