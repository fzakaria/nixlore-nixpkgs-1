From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 22 Jul 2024 20:00:28 +0000
Message-ID: <328519.rc1687077872@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1685107400@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1685107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1687077872
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-71vzo52vV4VilBnLZxIWDKIY08rfTavMZ57qgi4pip8=";
> +  };
> +
> +  doCheck = true;
> +
> +  subPackages =
> +    [ "cli/cmd/encore" "cli/cmd/git-remote-encore" "cli/cmd/tsbundler-encore" ];

Oh, I think that it is [no longer necessary when a lock file is passed](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file), still, this seems somewhat tricky to maintain to me
