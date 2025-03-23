From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 22:15:07 +0000
Message-ID: <392449.rc2009271170@nixpkgs.nixlore.dev>
In-Reply-To: <392449.rc2009264522@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.rc2009264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2009271170
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    description = "Official launcher for AlterWare Call of Duty mods";
> +    homepage = "https://github.com/mxve/alterware-launcher";
> +    changelog = "https://github.com/mxve/alterware-launcher/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "alterware-launcher";

ah, didn't know that either
