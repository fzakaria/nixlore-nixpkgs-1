From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] new python package spectra: init at 0.0.11
Date: Fri, 22 Nov 2024 10:08:14 +0000
Message-ID: <347979.rc1853668599@nixpkgs.nixlore.dev>
In-Reply-To: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev> <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979#discussion_r1853668599
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  # Two data sources. One for the code, another for the test data
> +  # thanks @rkoe. https://discourse.nixos.org/t/how-to-create-package-with-multiple-sources/9308/2
> +  srcs = [
> +    (fetchFromGitHub {
> +      name = pname;
> +      owner = "MultiQC";
> +      repo = "MultiQC";
> +      rev = "v${version}";

```suggestion
      rev = "refs/tags/v${version}";
```
