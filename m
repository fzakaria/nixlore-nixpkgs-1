From: "hucancode" <hucancode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Sun, 06 Apr 2025 02:54:26 +0000
Message-ID: <394608.rc2030020775@nixpkgs.nixlore.dev>
In-Reply-To: <394608.rc2029812937@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.rc2029812937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2030020775
X-GitHub-Login: hucancode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
> @@ -1,61 +1,75 @@
> [...]
>    curl,
>    libxml2,
>    libffi,
>    xar,
> -  versionCheckHook,
> +  rev ? "unknown",
> +  debug ? false,
> +  checks ? false,

I'm running the checks on x64, aarch on both linux and darwin to see which one passes. Seems like those tests are not expensive as I thought.
