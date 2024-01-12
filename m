From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] julia_110: init at 1.10.0
Date: Fri, 12 Jan 2024 02:32:17 +0000
Message-ID: <280153.c1888337758@nixpkgs.nixlore.dev>
In-Reply-To: <280153@nixpkgs.nixlore.dev>
References: <280153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280153#issuecomment-1888337758
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deduplication is looking great! I notice there's also a lot of similarity between `1.9-bin.nix` and `1.10-bin.nix`, and less so with `1.6-bin.nix`. Any chance of giving them the same treatment? It's not essential I think, but would be nice to do at some point.
