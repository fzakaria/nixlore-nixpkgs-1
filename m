From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqualung: init at 2.0
Date: Fri, 04 Jul 2025 20:06:13 +0000
Message-ID: <410096.rc2186065755@nixpkgs.nixlore.dev>
In-Reply-To: <410096.rc2186033443@nixpkgs.nixlore.dev>
References: <410096@nixpkgs.nixlore.dev> <410096.rc2186033443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410096#discussion_r2186065755
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqualung/package.nix b/pkgs/by-name/aq/aqualung/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-jUz5iOvXJTxsF4EA35RyxBawcen+flULlpZs9p67YsA=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    homepage = "https://aqualung.jeremyevans.net/";
> +    description = "Gapless music player";
> +    license = lib.licenses.gpl2;

You are correct! The text in every source file reads “or (at your option) any later version”. Suggestion accepted.
