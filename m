From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Tue, 10 Jun 2025 17:10:28 +0000
Message-ID: <415563.rc2138395464@nixpkgs.nixlore.dev>
In-Reply-To: <415563.patch.37e52ed95ea1@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev> <415563.patch.37e52ed95ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#discussion_r2138395464
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pve-tool/package.nix b/pkgs/by-name/pv/pve-tool/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Lightweight tool for managing Proxmox VE snapshots across multiple nodes in a cluster.";

```suggestion
    description = "Lightweight tool for managing Proxmox VE snapshots across multiple nodes in a cluster";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
