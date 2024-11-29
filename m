From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl-token-cli: init at 5.0.0
Date: Fri, 29 Nov 2024 09:35:47 +0000
Message-ID: <359834.rc1863232533@nixpkgs.nixlore.dev>
In-Reply-To: <359834.patch.e68804caf09f@nixpkgs.nixlore.dev>
References: <359834@nixpkgs.nixlore.dev> <359834.patch.e68804caf09f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359834#discussion_r1863232533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spl-token-cli/package.nix b/pkgs/by-name/sp/spl-token-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cargoHash = "sha256-k0fyf8qMSzQvooSspJT1EoPNzhnKDGl7zaSxTJUCZDc=";
> +
> +  meta = {
> +    homepage = "https://spl.solana.com/token";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    changelog = "https://github.com/solana-labs/solana-program-library/releases/tag/token-cli-v${version}";
> +    mainProgram = "";

Huh
