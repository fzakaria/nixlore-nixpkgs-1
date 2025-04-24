From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshieldv3: init at 0.2.2
Date: Thu, 24 Apr 2025 11:27:33 +0000
Message-ID: <401312.rc2058163505@nixpkgs.nixlore.dev>
In-Reply-To: <401312.patch.3d94ec323e89@nixpkgs.nixlore.dev>
References: <401312@nixpkgs.nixlore.dev> <401312.patch.3d94ec323e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401312#discussion_r2058163505
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unshieldv3/package.nix b/pkgs/by-name/un/unshieldv3/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool to extract .Z files from InstallShield V3 (Z) installers";
> +    homepage = "https://github.com/wfr/unshieldv3";

```suggestion
    homepage = "https://github.com/wfr/unshieldv3";
    changelog = "https://github.com/wfr/unshieldv3/releases/tag/v${finalAttrs.version}"
```
