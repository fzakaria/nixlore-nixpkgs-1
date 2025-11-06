From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voikko-fi: init at 2.5
Date: Thu, 06 Nov 2025 15:46:28 +0000
Message-ID: <420749.rc2499560586@nixpkgs.nixlore.dev>
In-Reply-To: <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev> <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749#discussion_r2499560586
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/voikko-fi";
> +
> +  enableParallelBuilding = true;
> +
> +  installTargets = "vvfst-install DESTDIR=$(out)/share/voikko-fi";

Might as well move `DESTDIR=` to `makeFlags`, I think
