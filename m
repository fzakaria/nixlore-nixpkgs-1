From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openstack-rs: init at 0.10.0
Date: Sun, 23 Mar 2025 04:02:49 +0000
Message-ID: <391649.rc2009005630@nixpkgs.nixlore.dev>
In-Reply-To: <391649.patch.3c6a660329bc@nixpkgs.nixlore.dev>
References: <391649@nixpkgs.nixlore.dev> <391649.patch.3c6a660329bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391649#discussion_r2009005630
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "OpenStack CLI and TUI implemented in Rust";
> +    homepage = "https://github.com/gtema/openstack";
> +    changelog = "https://github.com/gtema/openstack/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/gtema/openstack/releases/tag/v${finalAttrs.version}";
```
