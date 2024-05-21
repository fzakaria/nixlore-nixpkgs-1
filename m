From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Tue, 21 May 2024 09:22:10 +0000
Message-ID: <312401.rc1607957111@nixpkgs.nixlore.dev>
In-Reply-To: <312401.patch.7c2aeebf8063@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev> <312401.patch.7c2aeebf8063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1607957111
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ks/package.nix b/pkgs/by-name/ks/ks/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "ks";
> +    homepage = "https://github.com/loteoo/ks";
> +    description = "Command-line secrets manager powered by macOS keychains";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ivankovnatsky ];
> +    platform = lib.platforms.darwin;

CI meta check is failing because platform is not a valid meta attribute it should be `platforms`
