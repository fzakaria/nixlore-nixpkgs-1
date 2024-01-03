From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Wed, 03 Jan 2024 00:00:47 +0000
Message-ID: <277394.rc1439967523@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437948522@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437948522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1439967523
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, commandlines
> +, unittestCheckHook
> +, pexpect
> +, naked
> +, nix-update-script
> +}:
> +
> +buildPythonPackage rec {

I have been asking you for some time to explain that backgroundremover can also be used as a library.
Not subjectively, but objectively.
