From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Mon, 10 Mar 2025 02:19:22 +0000
Message-ID: <387888.rc1986515352@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986515352
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A bridge service that connects web wallets like Rabbit to BitBox02";
> +    homepage = "https://github.com/BitBoxSwiss/bitbox-bridge";
> +    downloadPage = "https://bitbox.swiss/download/";
> +    changelog = "https://github.com/BitBoxSwiss/bitbox-bridge/blob/master/CHANGELOG.md#${

Probably best to just do ${version} and replace masters here instead of doing all of this extra work.
