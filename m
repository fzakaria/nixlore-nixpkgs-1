From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Thu, 26 Sep 2024 06:37:16 +0000
Message-ID: <344515.rc1776464521@nixpkgs.nixlore.dev>
In-Reply-To: <344515.rc1776066914@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.rc1776066914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1776464521
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScripts = nix-update-script { };
> +
> +  meta = {
> +    description = "Wayland protocols but much more iterative";
> +    homepage = "https://github.com/misyltoad/frog-protocols";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    mainProgram = "frog-protocols";

This was added by `nix-init` and I didn't notice :sweat_smile:
