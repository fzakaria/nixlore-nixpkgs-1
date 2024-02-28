From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duden: 0.18.0 -> 0.19.1
Date: Wed, 28 Feb 2024 13:48:42 +0000
Message-ID: <291670.rc1505994444@nixpkgs.nixlore.dev>
In-Reply-To: <291670.rc1505038174@nixpkgs.nixlore.dev>
References: <291670@nixpkgs.nixlore.dev> <291670.rc1505038174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291670#discussion_r1505994444
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duden/package.nix b/pkgs/by-name/du/duden/package.nix
> @@ -35,6 +35,6 @@ python3.pkgs.buildPythonPackage rec {
>      homepage = "https://github.com/radomirbosak/duden";
>      changelog = "https://github.com/radomirbosak/duden/blob/${src.rev}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ linuxissuper ];

done
