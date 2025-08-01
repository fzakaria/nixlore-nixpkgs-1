From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honey-home: init at 0-unstable-2022-10-25
Date: Fri, 01 Aug 2025 11:23:47 +0000
Message-ID: <410606.rc2247739281@nixpkgs.nixlore.dev>
In-Reply-To: <410606.rc2247710429@nixpkgs.nixlore.dev>
References: <410606@nixpkgs.nixlore.dev> <410606.rc2247710429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410606#discussion_r2247739281
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honey-home/package.nix b/pkgs/by-name/ho/honey-home/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    }).overrideAttrs
> +      (_: {
> +        GIT_CONFIG_COUNT = 1;
> +        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +        GIT_CONFIG_VALUE_0 = "git@github.com:";
> +      });
> +
> +  patches = [ ./fix-build.patch ];

Sorry can't do all this, because upstream is not responsive
