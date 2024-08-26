From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 15:53:40 +0000
Message-ID: <337490.rc1731455523@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1731421339@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1731421339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731455523
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Jumper helps you jumping into directories and files that you frequently visit";
> +    homepage = "https://github.com/homerours/jumper";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ camerondugan ];

Leave it with `unix` and we'll wait and see what OfBorg builds. The macOS builds may take a while though.
