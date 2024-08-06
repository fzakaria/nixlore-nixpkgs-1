From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerogramme: init at 0.3.0
Date: Tue, 06 Aug 2024 13:47:29 +0000
Message-ID: <332674.rc1705573785@nixpkgs.nixlore.dev>
In-Reply-To: <332674.patch.086889c30ac0@nixpkgs.nixlore.dev>
References: <332674@nixpkgs.nixlore.dev> <332674.patch.086889c30ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332674#discussion_r1705573785
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  meta = {
> +    description = "Encrypted e-mail storage over Garage";
> +    homepage = "https://aerogramme.deuxfleurs.fr/";
> +    license = lib.licenses.eupl12;
> +    maintainers = with lib.maintainers; [ supinie ];

```suggestion
    maintainers = with lib.maintainers; [ supinie ];
    mainProgram = "aerogramme";
    platforms = lib.platforms.linux;
```
