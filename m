From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Tue, 02 Jan 2024 23:18:40 +0000
Message-ID: <278362.rc1439939553@nixpkgs.nixlore.dev>
In-Reply-To: <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev> <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#discussion_r1439939553
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldwarden/package.nix b/pkgs/by-name/go/goldwarden/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    install -Dm644 $src/resources/com.quexten.goldwarden.policy $out/usr/share/polkit-1/actions/com.quexten.goldwarden.policy
> +  '';
> +
> +  meta = with lib; {
> +    description = "A feature-packed Bitwarden compatible desktop integration";
> +    homepage = "https://github.com/quexten/goldwarden";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Please add yourself or someone who has confirmed as willing to maintain the package
