From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.cement: 3.0.10 -> 3.0.12
Date: Sat, 07 Dec 2024 08:32:54 +0000
Message-ID: <356440.rc1874370505@nixpkgs.nixlore.dev>
In-Reply-To: <356440.patch.bbd314463df3@nixpkgs.nixlore.dev>
References: <356440@nixpkgs.nixlore.dev> <356440.patch.bbd314463df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356440#discussion_r1874370505
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
> @@ -1,33 +1,86 @@
> [...]
> +
>    meta = with lib; {
>      description = "CLI Application Framework for Python";
> -    mainProgram = "cement";
>      homepage = "https://builtoncement.com/";
> +    changelog = "https://github.com/datafolklabs/cement/blob/${version}/CHANGELOG.md";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ eqyiel ];

we can probably remove eqyiel,  last commit  4 years ago
