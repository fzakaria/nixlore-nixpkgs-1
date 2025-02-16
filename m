From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.helium: init at 5.1.1
Date: Sun, 16 Feb 2025 19:11:27 +0000
Message-ID: <382605.rc1957393398@nixpkgs.nixlore.dev>
In-Reply-To: <382605.rc1957382969@nixpkgs.nixlore.dev>
References: <382605@nixpkgs.nixlore.dev> <382605.rc1957382969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382605#discussion_r1957393398
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  patches = [
> +    ./fix_helium_firefox_profile.patch # see https://github.com/mherrmann/helium/pull/132
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    selenium
> +  ];

Thank you, I changed in the new version. But, just to understand, what is the difference between "propagatedBuildInputs" and "dependencies" ?
