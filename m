From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] mattermost: remove redundant buildGoModule argument from callPackage site
Date: Mon, 17 Jun 2024 14:23:32 +0000
Message-ID: <320408.r2123060207@nixpkgs.nixlore.dev>
In-Reply-To: <320408@nixpkgs.nixlore.dev>
References: <320408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320408#pullrequestreview-2123060207
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Same as in the original PR; I've checked that after evaluation this is a no-op & the output hash of mattermost stays identical.

Reviewed-by: stuebinm <stuebinm@users.noreply.github.com>
