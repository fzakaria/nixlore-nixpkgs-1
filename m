From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sun, 18 Aug 2024 23:55:47 +0000
Message-ID: <335666.rc1721091855@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.8affc6a06fc1@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.8affc6a06fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721091855
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/setup-hook.sh b/pkgs/by-name/ju/just/setup-hook.sh
> @@ -1,7 +1,10 @@
> +# shellcheck shell=bash

Love to see it (especially with no lints disabled)
