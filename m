From: "YanniPapandreou" <YanniPapandreou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Thu, 16 Nov 2023 19:45:09 +0000
Message-ID: <267542.rc1396249456@nixpkgs.nixlore.dev>
In-Reply-To: <267542.rc1395153996@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev> <267542.rc1395153996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#discussion_r1396249456
X-GitHub-Login: YanniPapandreou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Textualize";
> +    repo = "textual-dev";
> +    rev = "fb5aa869784895066dbd0ec850d92ac9205cde73";

I've added a comment on my latest push and also asked upstream [here](https://github.com/Textualize/textual-dev/issues/26)
