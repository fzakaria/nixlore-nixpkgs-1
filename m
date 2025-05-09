From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awacs: unbreak, modernize
Date: Fri, 09 May 2025 16:21:49 +0000
Message-ID: <405314.rc2082025182@nixpkgs.nixlore.dev>
In-Reply-To: <405314.patch.7940544efbe4@nixpkgs.nixlore.dev>
References: <405314@nixpkgs.nixlore.dev> <405314.patch.7940544efbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405314#discussion_r2082025182
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
> @@ -3,30 +3,32 @@
> [...]
>  
>    pythonImportsCheck = [ "awacs" ];
>  
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
>    meta = with lib; {

removing this with lib would be good while your modernizing
