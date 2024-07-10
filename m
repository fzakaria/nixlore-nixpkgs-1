From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.craft-providers: 1.24.0 -> 1.24.1
Date: Wed, 10 Jul 2024 12:26:53 +0000
Message-ID: <325601.rc1672173589@nixpkgs.nixlore.dev>
In-Reply-To: <325601.rc1672124807@nixpkgs.nixlore.dev>
References: <325601@nixpkgs.nixlore.dev> <325601.rc1672124807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325601#discussion_r1672173589
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-24/default.nix b/pkgs/development/python-modules/keyring-24/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  meta = with lib; {
> +    description = "Store and access your passwords safely";
> +    homepage = "https://github.com/jaraco/keyring";
> +    changelog = "https://github.com/jaraco/keyring/blob/v${version}/NEWS.rst";
> +    license = licenses.mit;
> +    mainProgram = "keyring";
> +    maintainers = with maintainers; [ jnsgruk ];
> +    platforms = platforms.unix;

Removed, thanks.
