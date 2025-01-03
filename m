From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtbloader: init at 1.2.2
Date: Fri, 03 Jan 2025 12:57:39 +0000
Message-ID: <365174.rc1901761803@nixpkgs.nixlore.dev>
In-Reply-To: <365174.patch.eac962017005@nixpkgs.nixlore.dev>
References: <365174@nixpkgs.nixlore.dev> <365174.patch.eac962017005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365174#discussion_r1901761803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "EFI driver that finds and installs DeviceTree into the UEFI configuration table";
> +    homepage = "https://github.com/TravMurav/dtbloader";
> +    changelog = "https://github.com/TravMurav/dtbloader/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/TravMurav/dtbloader/releases/tag/${finalAttrs.version}";
```
