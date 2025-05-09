From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awacs: unbreak, modernize
Date: Fri, 09 May 2025 17:09:50 +0000
Message-ID: <405314.rc2082125351@nixpkgs.nixlore.dev>
In-Reply-To: <405314.rc2082025182@nixpkgs.nixlore.dev>
References: <405314@nixpkgs.nixlore.dev> <405314.rc2082025182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405314#discussion_r2082125351
X-GitHub-Login: PhiliPdB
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

Good point, done.
