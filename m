From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:24:32 +0000
Message-ID: <272380.c2212561076@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2212561076
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with getting this merged and submitting a followup PR with more docs, tests and better `compress-deps-json.py` and `fetch-deps.nix` (it works, but now that I looked into Maven docs I realized it doesn't yet handle all the cases). That would be more convenient as this PR requires relatively frequent rebasing.
