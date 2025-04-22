From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 11:05:41 +0000
Message-ID: <400760.rc2053883632@nixpkgs.nixlore.dev>
In-Reply-To: <400760.rc2053850746@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.rc2053850746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2053883632
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  pythonImportsCheck = [ "scspell" ];
> +
> +  meta = {
> +    description = "A spell checker for source code";
> +    homepage = "https://github.com/myint/scspell";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ guelakais ];

Keep the `with lib.maintainers;` here, that's what most packages are doing for the maintainer field.
