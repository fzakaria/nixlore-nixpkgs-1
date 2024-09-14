From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] you-have-mail-cli: init at 0.3.0
Date: Sat, 14 Sep 2024 08:33:47 +0000
Message-ID: <334403.rc1759696993@nixpkgs.nixlore.dev>
In-Reply-To: <334403.patch.76abf6f43f82@nixpkgs.nixlore.dev>
References: <334403@nixpkgs.nixlore.dev> <334403.patch.76abf6f43f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334403#discussion_r1759696993
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/you-have-mail-cli/package.nix b/pkgs/by-name/yo/you-have-mail-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Small application to notify you when you receive an email in your email account";
> +    homepage = "https://github.com/LeanderBB/you-have-mail-cli";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ baksa ];

missing `mainProgram`
