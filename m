From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Fri, 30 Aug 2024 15:58:43 +0000
Message-ID: <328747.r2272880908@nixpkgs.nixlore.dev>
In-Reply-To: <328747@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#pullrequestreview-2272880908
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

as mentioned in the comments, there's some odd behavior when adding multiple plugins, but this is likely due to issues within `withPlugins`, or how the application sources plugins.

i'm approving this, because i don't believe that these findings should block this PR.

Reviewed-by: sudoforge <sudoforge@users.noreply.github.com>
