From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerc: refactor and adopt
Date: Mon, 27 Jan 2025 14:14:04 +0000
Message-ID: <376879.rc1930597157@nixpkgs.nixlore.dev>
In-Reply-To: <376879.rc1930589145@nixpkgs.nixlore.dev>
References: <376879@nixpkgs.nixlore.dev> <376879.rc1930589145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376879#discussion_r1930597157
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
> @@ -85,12 +82,19 @@ buildGoModule rec {
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      description = "Email client for your terminal";
>      homepage = "https://aerc-mail.org/";
> -    maintainers = [ ];
> +    changelog = "https://git.sr.ht/~rjarry/aerc/tree/${version}/item/CHANGELOG.md";
> +    maintainers = with lib.maintainers; [ defelo ];

done :+1:
