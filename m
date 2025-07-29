From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Tue, 29 Jul 2025 21:14:31 +0000
Message-ID: <419593.rc2241033141@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2241033141
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  rtf-tokenize ? python3Packages.rtf-tokenize,
> +  setuptools ? python3Packages.setuptools,
> +  versionCheckHook,
> +  wcwidth ? python3Packages.wcwidth,
> +  wheel ? python3Packages.wheel,
> +  xlib ? python3Packages.xlib,
> +
> +  python3Packages,

I think taking `python3Packages` as an argument fails with recent `nixpkgs` — I tried recently and it threw an error 🤔
