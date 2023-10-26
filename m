From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplicial: init at 1.0.1
Date: Thu, 26 Oct 2023 10:20:15 +0000
Message-ID: <263448.rc1372932351@nixpkgs.nixlore.dev>
In-Reply-To: <263448.patch.4be2f8d3ed26@nixpkgs.nixlore.dev>
References: <263448@nixpkgs.nixlore.dev> <263448.patch.4be2f8d3ed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263448#discussion_r1372932351
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  pythonImportsCheck = [ "simplicial" ];
> +
> +  meta = with lib; {
> +    description = "Simplicial topology in Python";
> +    homepage = "git@github.com:simoninireland/simplicial.git";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

As discussed we require maintainers for newly submitted packages. Please create your maintainer handle in a separate commit before this one, but still in this PR.
