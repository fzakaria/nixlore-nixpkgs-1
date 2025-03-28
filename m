From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 06:29:09 +0000
Message-ID: <393900.rc2018000576@nixpkgs.nixlore.dev>
In-Reply-To: <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev> <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900#discussion_r2018000576
X-GitHub-Login: genga898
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

```suggestion
    maintainers = with lib.maintainers; [ awwpotato ];
```
