From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: refactor passthru on source
Date: Tue, 17 Jun 2025 17:04:37 +0000
Message-ID: <417584.r2936452610@nixpkgs.nixlore.dev>
In-Reply-To: <417584@nixpkgs.nixlore.dev>
References: <417584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417584#pullrequestreview-2936452610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like `applyPatches` needs to use `lib.extendMkDerivation` so that it can use finalAttrs style.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
