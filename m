From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Tue, 25 Mar 2025 05:48:20 +0000
Message-ID: <361923.rc2011355059@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.9e5a17c737d2@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.9e5a17c737d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2011355059
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Experimental high-performance remote file copy utility for long-distance internet connections";
> +    homepage = "https://github.com/crazyscot/qcp";
> +    changelog = "https://github.com/crazyscot/qcp/releases/tag/v{version}";

```suggestion
    changelog = "https://github.com/crazyscot/qcp/releases/tag/v${finalAttrs.version}";
```
