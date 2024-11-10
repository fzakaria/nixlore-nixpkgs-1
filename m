From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: `2.2.0` -> `3.0.2`
Date: Sun, 10 Nov 2024 22:17:41 +0000
Message-ID: <354955.rc1835796079@nixpkgs.nixlore.dev>
In-Reply-To: <354955.rc1835768506@nixpkgs.nixlore.dev>
References: <354955@nixpkgs.nixlore.dev> <354955.rc1835768506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354955#discussion_r1835796079
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -5,53 +5,62 @@
>    python311,
>    testers,
>    nix-update-script,
> +  extraPackages ? [ ],

Oh, shoot... I think I remember seeing a notification for that a long time ago... sorry. I'll take a look closer at that new functionality.
