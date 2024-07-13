From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-macos: init at 10.15.2-265540
Date: Sat, 13 Jul 2024 10:14:37 +0000
Message-ID: <326770.rc1676801413@nixpkgs.nixlore.dev>
In-Reply-To: <326770.rc1676800360@nixpkgs.nixlore.dev>
References: <326770@nixpkgs.nixlore.dev> <326770.rc1676800360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326770#discussion_r1676801413
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-macos/package.nix b/pkgs/by-name/te/telegram-macos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-ne087xxFihsv+3UMFFk3zGzaweRG9o8mVwXkMIwH/9Y=";
> +  };
> +
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  installPhase = ''

Then perhaps it should be named `telegram-swift` per the repo and could be built from source.
