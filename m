From: "knvpk" <knvpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.harlequin-mysql: init at 0.3.0
Date: Fri, 08 Nov 2024 17:48:24 +0000
Message-ID: <353633.rc1834835550@nixpkgs.nixlore.dev>
In-Reply-To: <353633.rc1834624901@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev> <353633.rc1834624901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633#discussion_r1834835550
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "harlequin"
> +  ];
> +
> +  meta = {
> +    description = "A Harlequin adapter for MySQL";
> +    homepage = "https://pypi.org/project/harlequin-mysql/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pcboy ];

Hi @FliegendeWurst , I want to maintain this, so shall i add it in `maintainers-list.nix`?
