From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.14.0 -> 0.14.2
Date: Sun, 22 Sep 2024 21:58:47 +0000
Message-ID: <343766.c2366983011@nixpkgs.nixlore.dev>
In-Reply-To: <343766@nixpkgs.nixlore.dev>
References: <343766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343766#issuecomment-2366983011
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting.  You must be right because there's no mention of `ruff` in the Livebook repo and the Python looks like it's just a codemirror JavaScript thing.

I guess I'm surprised because I've never seen `ruff` compiled like this when running tests in the past.  I suppose the real reason is that the version was bumped [recently](https://github.com/NixOS/nixpkgs/commit/5b6c4e972b531ea1f9a4f1c45ff3bed2ee323ffd) and Hydra hasn't built it yet.
