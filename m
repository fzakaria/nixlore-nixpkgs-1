From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 04 Jan 2024 07:08:10 +0000
Message-ID: <277811.rc1441407258@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1441407258
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation b/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
> @@ -0,0 +1,16 @@
> +CONFIG_DIR=$HOME/.yjp/config
> +if [ ! -d $CONFIG_DIR ]; then
> +    mkdir -p $CONFIG_DIR
> +fi

Do you think it’d be possible to do this after assignment of `YS` in the startup script so that changing `YOURKIT_HOME` is handled?
