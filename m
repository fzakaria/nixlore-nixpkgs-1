From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Thu, 03 Oct 2024 08:12:02 +0000
Message-ID: <335188.rc1785811684@nixpkgs.nixlore.dev>
In-Reply-To: <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1785811684
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/update.sh b/pkgs/by-name/xc/xcursor-pro/update.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix-prefetch jq

```suggestion
#!nix-shell -i bash -p nix-prefetch jq
```

Small nitpick.
