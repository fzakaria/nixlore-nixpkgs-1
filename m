From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flameshot: fix build on Darwin
Date: Fri, 30 Aug 2024 04:33:41 +0000
Message-ID: <336647.r2271139026@nixpkgs.nixlore.dev>
In-Reply-To: <336647@nixpkgs.nixlore.dev>
References: <336647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336647#pullrequestreview-2271139026
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we keep the reformatting to be its own commit? It makes it easier to review the changes (and the formatting commit can then be excluded via `.git-blame-ignore-revs`)
