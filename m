From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resorter: init at 0-unstable-2023-07-14
Date: Tue, 19 Mar 2024 16:05:50 +0000
Message-ID: <291453.rc1530681122@nixpkgs.nixlore.dev>
In-Reply-To: <291453.patch.661165e502a3@nixpkgs.nixlore.dev>
References: <291453@nixpkgs.nixlore.dev> <291453.patch.661165e502a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291453#discussion_r1530681122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resorter/package.nix b/pkgs/by-name/re/resorter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A tool to sort a list of items based on pairwise comparisons";
> +    homepage = "https://github.com/hiAndrewQuinn/resorter";
> +    license = with lib.licenses; [ cc0 ];
> +    maintainers = with lib.maintainers; [ ];

This should be set
