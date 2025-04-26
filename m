From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e1s: add carlossless to maintainers
Date: Sat, 26 Apr 2025 12:15:51 +0000
Message-ID: <401801.rc2061273538@nixpkgs.nixlore.dev>
In-Reply-To: <401801.rc2061144244@nixpkgs.nixlore.dev>
References: <401801@nixpkgs.nixlore.dev> <401801.rc2061144244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401801#discussion_r2061273538
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
> @@ -25,6 +25,6 @@ buildGoModule {
>      changelog = "https://github.com/keidarcy/e1s/releases/tag/v${version}";
>      license = licenses.mit;
>      mainProgram = "e1s";
> -    maintainers = with maintainers; [ zelkourban ];
> +    maintainers = with maintainers; [ zelkourban carlossless ];

Thanks, addressed.
