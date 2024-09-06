From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 06 Sep 2024 11:46:24 +0000
Message-ID: <340011.rc1746987746@nixpkgs.nixlore.dev>
In-Reply-To: <340011.r2286075855@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev> <340011.r2286075855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1746987746
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  # Package metadata
> +  meta = with lib; {
> +    description = "AutoGluon: AutoML Toolkit for Deep Learning";
> +    homepage = "https://github.com/autogluon/autogluon";
> +
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ rrrodzilla ];

You should add yourself to the https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit `maintainers: add rrrodzilla` (make sure this commit comes before the package initialization commit)

Read https://github.com/NixOS/nixpkgs/tree/master/maintainers
