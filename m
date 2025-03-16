From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Sun, 16 Mar 2025 22:17:08 +0000
Message-ID: <390431.rc1997748007@nixpkgs.nixlore.dev>
In-Reply-To: <390431.patch.deac75b41335@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev> <390431.patch.deac75b41335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#discussion_r1997748007
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "VM detection library and tool";
> +    homepage = "https://github.com/kernelwernel/VMAware";

```suggestion
    homepage = "https://github.com/kernelwernel/VMAware";
    changelog = "https://github.com/kernelwernel/VMAware/releases/tag/v${version}";
```
