From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: generate shell completions
Date: Sat, 14 Dec 2024 09:49:25 +0000
Message-ID: <365144.rc1885001902@nixpkgs.nixlore.dev>
In-Reply-To: <365144.patch.cc419ccaefba@nixpkgs.nixlore.dev>
References: <365144@nixpkgs.nixlore.dev> <365144.patch.cc419ccaefba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365144#discussion_r1885001902
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -52,6 +54,13 @@ rustPlatform.buildRustPackage rec {
>    # requires unstable rust features
>    RUSTC_BOOTSTRAP = 1;
>  
> +  postInstall = ''
> +    installShellCompletion --cmd eww \

optional: https://github.com/NixOS/nixpkgs/issues/308283
