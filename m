From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-myst: init at 0.2.1
Date: Fri, 26 Jul 2024 01:52:21 +0000
Message-ID: <329919.rc1692387242@nixpkgs.nixlore.dev>
In-Reply-To: <329919.rc1691832318@nixpkgs.nixlore.dev>
References: <329919@nixpkgs.nixlore.dev> <329919.rc1691832318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329919#discussion_r1692387242
X-GitHub-Login: mattkang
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

Thanks! I believe I've fixed this in b1eab58dee0f669dfda1575bc552bec10bb471ef
