From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-cli: init at 0.25.0; sbom-utility: init at 0.15.0
Date: Sat, 13 Apr 2024 19:48:49 +0000
Message-ID: <299753.rc1564221264@nixpkgs.nixlore.dev>
In-Reply-To: <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
References: <299753@nixpkgs.nixlore.dev> <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299753#discussion_r1564221264
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nugetDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    description = "CycloneDX CLI tool for SBOM analysis, merging, diffs and format conversions. ";
> +    homepage = "https://github.com/CycloneDX/cyclonedx-cli";
> +    maintainers = with maintainers; [ thillux ];
> +    license = licenses.asl20;
> +    platforms = with platforms; (linux ++ darwin);

```suggestion
    platforms = with platforms; (linux ++ darwin);
    mainProgram = "cyclonedx-cli";
```
