From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinfoil-cli: init at 0.0.11
Date: Thu, 20 Mar 2025 16:40:03 +0000
Message-ID: <391189.rc2006049202@nixpkgs.nixlore.dev>
In-Reply-To: <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
References: <391189@nixpkgs.nixlore.dev> <391189.patch.2268e64beeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391189#discussion_r2006049202
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinfoil-cli/package.nix b/pkgs/by-name/ti/tinfoil-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/tinfoil-cli $out/bin/tinfoil
> +  '';
> +
> +  meta = {
> +    description = "Command-line interface for making verified HTTP requests to Tinfoil enclaves and validating attestation documents";
> +    homepage = "https://github.com/tinfoilsh/tinfoil-cli";

```suggestion
    homepage = "https://github.com/tinfoilsh/tinfoil-cli";
    changelog = "https://github.com/tinfoilsh/tinfoil-cli/releases/tag/v${version}";
```
