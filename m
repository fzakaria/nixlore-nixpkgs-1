From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-cli: init at 0.25.0; sbom-utility: init at 0.15.0
Date: Sat, 13 Apr 2024 19:48:46 +0000
Message-ID: <299753.rc1564221246@nixpkgs.nixlore.dev>
In-Reply-To: <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
References: <299753@nixpkgs.nixlore.dev> <299753.patch.3935b40f3c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299753#discussion_r1564221246
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-kAMSdUMr/NhsbMBViFJQlzgUNnxWgi/CLb3CW9OpWFo=";
> +  };
> +
> +  nugetDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    description = "CycloneDX CLI tool for SBOM analysis, merging, diffs and format conversions. ";
> +    homepage = "https://github.com/CycloneDX/cyclonedx-cli";

Some tools (e. g., `nix-update` or bots) will add a link to the change log in the commit message and/or the PR description.

```suggestion
    homepage = "https://github.com/CycloneDX/cyclonedx-cli";
    changelog = "https://github.com/CycloneDX/cyclonedx-cli/releases/tag/v${version}";
```
