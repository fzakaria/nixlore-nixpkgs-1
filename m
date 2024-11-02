From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fabric: enable tests
Date: Sat, 02 Nov 2024 23:21:31 +0000
Message-ID: <353133.rc1826870554@nixpkgs.nixlore.dev>
In-Reply-To: <353133.patch.06075b439cbd@nixpkgs.nixlore.dev>
References: <353133@nixpkgs.nixlore.dev> <353133.patch.06075b439cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353133#discussion_r1826870554
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
> @@ -1,58 +1,71 @@
> [...]
> +  ];
> +
>    meta = with lib; {
>      description = "Pythonic remote execution";
> -    mainProgram = "fab";
>      homepage = "https://www.fabfile.org/";
> +    changelog = "https://www.fabfile.org/changelog.html";
>      license = licenses.bsd2;

maybe inline the `lib` reference?
