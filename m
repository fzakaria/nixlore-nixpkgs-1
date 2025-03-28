From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 20:44:41 +0000
Message-ID: <393900.rc2019334570@nixpkgs.nixlore.dev>
In-Reply-To: <393900.rc2018000576@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev> <393900.rc2018000576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900#discussion_r2019334570
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "List and activate Azure Entra ID Privileged Identity Management roles from the CLI";
> +    homepage = "https://github.com/netr0m/az-pim-cli";
> +    changelog = "https://github.com/netr0m/az-pim-cli/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.awwpotato ];

this can be changed if/when another maintainer is added
