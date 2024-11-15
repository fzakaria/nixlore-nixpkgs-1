From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:13:43 +0000
Message-ID: <355785.rc1843069335@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2437468389@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2437468389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843069335
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)
> +for i in %out%/share/porn-vault/*; do
> +  ln -s $i .
> +done
> +[[ -z "${PV_CONFIG_FOLDER}" ]] || install -Dm111 %izzy%/bin/izzy $PV_CONFIG_FOLDER/izzy

```suggestion
[[ -z "${PV_CONFIG_FOLDER}" ]] || install -Dm111 @izzy@/bin/izzy $PV_CONFIG_FOLDER/izzy
```
