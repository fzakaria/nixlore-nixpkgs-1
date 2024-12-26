From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 22:28:51 +0000
Message-ID: <368404.rc1898132487@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898103055@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898103055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898132487
X-GitHub-Login: lilyball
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

If we want to try and build this with `xcodebuild` we can do what the MacVim derivation does, which punches a hole in the macOS sandbox so it can run `xcodebuild`. Though of course if we can get it built without that it would be much better.
