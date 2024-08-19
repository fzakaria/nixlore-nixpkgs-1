From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 07:19:02 +0000
Message-ID: <335666.rc1721317632@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721091855@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721091855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721317632
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/setup-hook.sh b/pkgs/by-name/ju/just/setup-hook.sh
> @@ -1,7 +1,10 @@
> +# shellcheck shell=bash

Right, so about shellcheck: We don't run it in CI. I just wanted to make sure I wasn't doing anything stupid, so I ran shellcheck on those hook files. While at it, I fixed up the most basic things. Some hooks were already shellchecked, so I aligned my changes with what was already there. Some other hooks would have required much bigger changes, so I left them alone for now.
