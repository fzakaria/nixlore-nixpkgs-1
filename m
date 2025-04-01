From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode: init at 0.5.3
Date: Tue, 01 Apr 2025 22:06:38 +0000
Message-ID: <394565.rc2023739626@nixpkgs.nixlore.dev>
In-Reply-To: <394565.patch.6379453fa35b@nixpkgs.nixlore.dev>
References: <394565@nixpkgs.nixlore.dev> <394565.patch.6379453fa35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394565#discussion_r2023739626
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
> @@ -2,42 +2,36 @@
> [...]
> -  inherit version src;
> -  pyproject = true;
> -  disabled = pythonOlder "3.9";
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
> -    hash = "sha256-IogdMRj1eHRLtdNFdGNInpEQAAbRpM248GqkY+Mgu10=";
> +    hash = "";

Empty hash.
