From: "zane-weissman" <zane-weissman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: fix nginx options and make slskd.yml writable
Date: Mon, 15 Apr 2024 13:41:10 +0000
Message-ID: <291684.r2001152553@nixpkgs.nixlore.dev>
In-Reply-To: <291684@nixpkgs.nixlore.dev>
References: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684#pullrequestreview-2001152553
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This commit has substantial conflicts with [this recent commit](https://github.com/NixOS/nixpkgs/commit/4da76cc6f486dfb7ff3c45e64fdb3e65e020463b) but makes some significant improvements in my opinion, namely fixing nginx.enable (the commit I linked disables the nginx config if the "domain" option is null) and removing the SSL and ACME options from slskd's nginx settings.

I also like the look of the other features here that don't conflict so directly (e.g. editable YAML and bindadress).

I would love to see these changes go through. @loutr, if you don't want to rebase these commits on top of the latest, I would be happy to do it and submit a new PR sometime in the next couple of weeks.
