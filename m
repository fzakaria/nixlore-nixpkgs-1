From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.intbitset: adopt, reformat
Date: Fri, 10 May 2024 07:46:33 +0000
Message-ID: <310477.rc1596394239@nixpkgs.nixlore.dev>
In-Reply-To: <310477.rc1596389625@nixpkgs.nixlore.dev>
References: <310477@nixpkgs.nixlore.dev> <310477.rc1596389625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310477#discussion_r1596394239
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intbitset/default.nix b/pkgs/development/python-modules/intbitset/default.nix
> @@ -17,19 +18,15 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
>      description = "C-based extension implementing fast integer bit sets";
>      homepage = "https://github.com/inveniosoftware/intbitset";
>      changelog = "https://github.com/inveniosoftware-contrib/intbitset/blob/v${version}/CHANGELOG.rst";
>      license = licenses.lgpl3Plus;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ sigmanificient ];

~~@fabaff   https://github.com/NixOS/nixpkgs/issues/208242~~

ignore my comment
