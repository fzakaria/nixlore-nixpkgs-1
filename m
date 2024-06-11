From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:19:46 +0000
Message-ID: <318673.rc1635163031@nixpkgs.nixlore.dev>
In-Reply-To: <318673.patch.e7742c71adeb@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.patch.e7742c71adeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635163031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode-oss/product.nix b/pkgs/applications/editors/vscode/vscode-oss/product.nix
> @@ -0,0 +1,408 @@
> [...]
> +    "vsmarketplacebadge.apphb.com"
> +    "www.bithound.io"
> +    "www.versioneye.com"
> +  ];
> +  extensionAllowedBadgeProvidersRegex = [
> +    "^https:\\/\\/github\\.com\\/[^/]+\\/[^/]+\\/(actions\\/)?workflows\\/.*badge\\.svg"
> +  ];
> +  extensionEnabledApiProposals = {

This seems rather aggressive to put this into nix code. Can't we read that from the downloaded source file?
