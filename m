From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Sat, 18 May 2024 13:21:50 +0000
Message-ID: <311759.rc1605789661@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1605759108@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1605759108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1605789661
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "esper";
> +  version = "3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "benmoran56";
> +    repo = "esper";
> +    rev = "refs/tag/v${version}";

one day i'll finally not do stupid mistakes :sweat_smile:
