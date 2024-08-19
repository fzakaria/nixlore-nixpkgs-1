From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 01:32:30 +0000
Message-ID: <335666.rc1721120308@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721091855@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721091855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721120308
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/setup-hook.sh b/pkgs/by-name/ju/just/setup-hook.sh
> @@ -1,7 +1,10 @@
> +# shellcheck shell=bash

Out of curiosity, do we run shellcheck on CI for validation or this line is for manual editing?
