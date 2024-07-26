From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-myst: init at 0.2.1
Date: Fri, 26 Jul 2024 07:20:30 +0000
Message-ID: <329919.rc1692622105@nixpkgs.nixlore.dev>
In-Reply-To: <329919.rc1691832318@nixpkgs.nixlore.dev>
References: <329919@nixpkgs.nixlore.dev> <329919.rc1691832318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329919#discussion_r1692622105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-myst/default.nix b/pkgs/development/python-modules/mdformat-myst/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [ "mdformat_myst" ];
> +
> +  meta = with lib; {
> +    description = "Mdformat plugin for MyST compatibility";
> +    homepage = "https://github.com/executablebooks/mdformat-myst";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ MattKang ];

Please format your commit message like other ones adding maintainers and swap the order of your commits.
