From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 23:04:04 +0000
Message-ID: <368404.rc1898139933@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898103055@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898103055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898139933
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      fast, feature-rich, and native. While there are many excellent terminal
> +      emulators available, they all force you to choose between speed,
> +      features, or native UIs. Ghostty provides all three.
> +    '';
> +    downloadPage = "https://ghostty.org/download";
> +
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

I think it makes more sense for the moment to repackage the DMG. We do that for other packages, for example, MS Teams.
I suggest this because it's cleaner than punching holes into the sandbox, and it's less likely to have side effects.
Though it is quite interesting that according to the link @anund shared, it seems to build.
