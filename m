From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Aws updates
Date: Sat, 16 Nov 2024 00:04:04 +0000
Message-ID: <340368.r2439939425@nixpkgs.nixlore.dev>
In-Reply-To: <340368@nixpkgs.nixlore.dev>
References: <340368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340368#pullrequestreview-2439939425
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good and downstream dependers such as Nix still build (with s2n-tls cherry-picked). Would be nice to add `# nixpkgs-update: no auto update` to these if you're up for it.
