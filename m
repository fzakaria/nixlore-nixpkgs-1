From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalene: 1.5.49 -> 1.5.51
Date: Sun, 02 Feb 2025 02:15:46 +0000
Message-ID: <376439.rc1938383140@nixpkgs.nixlore.dev>
In-Reply-To: <376439.rc1938366224@nixpkgs.nixlore.dev>
References: <376439@nixpkgs.nixlore.dev> <376439.rc1938366224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376439#discussion_r1938383140
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -109,5 +109,6 @@ buildPythonPackage rec {
>      mainProgram = "scalene";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ sarahec ];
> +    platforms = [ "x86_64-linux" ];

Done. I'll work with upstream to sort out a solution.
