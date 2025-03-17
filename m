From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Mon, 17 Mar 2025 17:59:29 +0000
Message-ID: <390196.c2730411421@nixpkgs.nixlore.dev>
In-Reply-To: <390196@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#issuecomment-2730411421
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok for me, but I think that `passthru.updateScript` is set to `nix-update-script {}` by default for all python packages.

If so, I'll have to finish up the alternate updater. The default `nix-update-script` calls the python update script and it generates incorrect updates for this.
