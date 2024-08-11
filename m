From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Sun, 11 Aug 2024 02:52:29 +0000
Message-ID: <325971.c2282363260@nixpkgs.nixlore.dev>
In-Reply-To: <325971@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#issuecomment-2282363260
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps, `posting` requires `pytest-textual-snapshot>=1.0.0`, but it is packaged as of `0.4.0` in nixpkgs.
https://github.com/darrenburns/posting/blob/601d78a4a40620661d175c6939dbdd7b7c6302a9/pyproject.toml#L58
