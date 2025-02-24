From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.atproto: init at 0.0.59
Date: Mon, 24 Feb 2025 10:45:05 +0000
Message-ID: <383978.c2678038165@nixpkgs.nixlore.dev>
In-Reply-To: <383978@nixpkgs.nixlore.dev>
References: <383978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383978#issuecomment-2678038165
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream was updated to 0.0.59 ([release notes](https://github.com/MarshalX/atproto/releases/tag/v0.0.59)). I would have normally not bumped it here in the PR and instead waited for the nix-update bot, but this allows us to remove `cryptography` and `httpx` from `pythonRelaxDeps`, which I think is worthwile.
