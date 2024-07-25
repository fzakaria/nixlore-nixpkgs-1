From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-myst: init at 0.2.1
Date: Thu, 25 Jul 2024 17:01:09 +0000
Message-ID: <329919.rc1691832318@nixpkgs.nixlore.dev>
In-Reply-To: <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
References: <329919@nixpkgs.nixlore.dev> <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329919#discussion_r1691832318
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

You need to add yourself to `maintainers/maintainer-list.nix` in a separate commit.
