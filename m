From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chain: init at 0-unstable-2024-08-09
Date: Thu, 19 Sep 2024 15:53:56 +0000
Message-ID: <342850.rc1767079167@nixpkgs.nixlore.dev>
In-Reply-To: <342850.rc1766687206@nixpkgs.nixlore.dev>
References: <342850@nixpkgs.nixlore.dev> <342850.rc1766687206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342850#discussion_r1767079167
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  nativeCheckInputs = [ git ];
> +
> +  meta = with lib; {
> +    description = "Tool for rebasing a chain of local git branches";

This project doesn't provide any changelog or any kind of releases, not even tags. Not sure what I could link as a changelog.
