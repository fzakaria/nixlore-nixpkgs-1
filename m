From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 21:39:12 +0000
Message-ID: <368404.rc1898117777@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898103055@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898103055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898117777
X-GitHub-Login: jcollie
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

I don't think that anyone has tried since the darwin refactor. _I_ won't be doing that work because I don't have a macOS machine to test on.
