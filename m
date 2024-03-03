From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marge-bot: init at 0.10.1
Date: Sun, 03 Mar 2024 03:29:20 +0000
Message-ID: <292846.rc1510158204@nixpkgs.nixlore.dev>
In-Reply-To: <292846.rc1510025339@nixpkgs.nixlore.dev>
References: <292846@nixpkgs.nixlore.dev> <292846.rc1510025339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292846#discussion_r1510158204
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marge-bot/package.nix b/pkgs/by-name/ma/marge-bot/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A merge bot for GitLab";
> +    homepage = "https://gitlab.com/marge-org/marge-bot";
> +    changelog = "https://gitlab.com/marge-org/marge-bot/-/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ bcdarwin ];
> +    mainProgram = "marge-bot";

Sorry, you're completely right, forgot to change from `nix-init`'s default
