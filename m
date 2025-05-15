From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: deprecate zotero_7 alias
Date: Thu, 15 May 2025 09:59:19 +0000
Message-ID: <407297.c2883254435@nixpkgs.nixlore.dev>
In-Reply-To: <407297@nixpkgs.nixlore.dev>
References: <407297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407297#issuecomment-2883254435
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the 25.05 branch-off is tomorrow and we are still in breaking-changes-freeze, could you split this into two PRs? Then we can merge the one changing the alias to point to zotero immediately, and the one deprecating the alias after the branch-off.
