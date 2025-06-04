From: "JeanCASPAR" <JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpcleaner: init at 2.0.5-unstable-2025-04-25
Date: Wed, 04 Jun 2025 22:08:36 +0000
Message-ID: <406968.rc2127524158@nixpkgs.nixlore.dev>
In-Reply-To: <406968.rc2122923308@nixpkgs.nixlore.dev>
References: <406968@nixpkgs.nixlore.dev> <406968.rc2122923308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406968#discussion_r2127524158
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpcleaner/package.nix b/pkgs/by-name/wp/wpcleaner/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  dontConfigure = true;
> +
> +  patches = [
> +    ./0001-fix-script-names-and-remove-getdown.patch
> +    ./0002-dont-build-javadoc.patch
> +  ];

I added some comments, see https://github.com/NixOS/nixpkgs/pull/406968/files#diff-5b01801ee3ba52963a6b8316fb1d94e8f3bf63d0345838556c7dd189665e1955R36-R45. These patches are supposed to stay.
