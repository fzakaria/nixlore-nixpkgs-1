From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Mon, 24 Jun 2024 04:03:29 +0000
Message-ID: <322087.rc1650305758@nixpkgs.nixlore.dev>
In-Reply-To: <322087.patch.07981399fa34@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.patch.07981399fa34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1650305758
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = {
> +    description = "Small and simple app to convert numbers to a different base";
> +    homepage = "https://github.com/fizzyizzy05/binary";
> +    changelog = "https://github.com/fizzyizzy05/binary/releases/tag/${src.rev}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    mainProgram = "binary";
> +    platforms = lib.platforms.linux;

Is this Linux-only?
