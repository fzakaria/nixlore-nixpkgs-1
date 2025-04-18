From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensurge: init at 0.6.1.2, surgescript: init at 0.6.1
Date: Fri, 18 Apr 2025 16:46:55 +0000
Message-ID: <399784.rc2050863859@nixpkgs.nixlore.dev>
In-Reply-To: <399784.patch.cb2436316f5a@nixpkgs.nixlore.dev>
References: <399784@nixpkgs.nixlore.dev> <399784.patch.cb2436316f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399784#discussion_r2050863859
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surgescript/package.nix b/pkgs/by-name/su/surgescript/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "surgescript";
> +    description = "Scripting language for games";
> +    homepage = "https://docs.opensurge2d.org/";

```suggestion
    homepage = "https://docs.opensurge2d.org/";
    downloadPage = "https://github.com/alemart/surgescript";
```
