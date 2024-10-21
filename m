From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Mon, 21 Oct 2024 15:12:10 +0000
Message-ID: <349304.rc1809017814@nixpkgs.nixlore.dev>
In-Reply-To: <349304.rc1808699009@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev> <349304.rc1808699009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#discussion_r1809017814
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  meta = {
> +    description = "A minecraft client application made using svelte + tauri";
> +    homepage = "https://norisk.gg";
> +    changelog = "https://github.com/NoRiskClient/noriskclient-launcher";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "noriskclient-launcher";
> +    platforms = lib.platforms.all;

Done
