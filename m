From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Wed, 20 Mar 2024 12:04:12 +0000
Message-ID: <294716.rc1531966336@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1530301330@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1530301330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1531966336
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +   jansson
> +   wrapGAppsHook
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  prePatch = ''
> +    substituteAllInPlace ./src/ibmsl.c

> What is replaced here?

The @out@ [here](https://github.com/tobz619/MediaSyncLiteLinuxNix/blob/d0d5caa2a1bb260f8081e4cf49cb0219b123f682/src/ibmsl.c#L671)
