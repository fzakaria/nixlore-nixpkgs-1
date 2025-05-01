From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Thu, 01 May 2025 09:16:47 +0000
Message-ID: <403234.rc2070046192@nixpkgs.nixlore.dev>
In-Reply-To: <403234.patch.222b02efef34@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev> <403234.patch.222b02efef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#discussion_r2070046192
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camilladsp/package.nix b/pkgs/by-name/ca/camilladsp/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${pname}";
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "A flexible cross-platform IIR and FIR engine for crossovers, room correction etc";
> +    homepage = "https://github.com/HEnquist/${pname}";
> +    changelog = "https://github.com/HEnquist/${pname}/blob/${src.rev}/CHANGELOG.md";

```suggestion
    homepage = "https://github.com/HEnquist/camilladsp";
    changelog = "https://github.com/HEnquist/camilladsp/blob/v${finalAttrs.version}/CHANGELOG.md";
```
