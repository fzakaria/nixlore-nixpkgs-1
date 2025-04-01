From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Tue, 01 Apr 2025 22:23:14 +0000
Message-ID: <390482.rc2023753316@nixpkgs.nixlore.dev>
In-Reply-To: <390482.patch.9856460dbda3@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev> <390482.patch.9856460dbda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r2023753316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  src = srcs.${stdenvNoCC.hostPlatform.system} or throwSystem;
> +
> +  meta = {
> +    homepage = "https://hamrs.app/";
> +    description = "Simple, portable logger tailored for activities like
> +Parks on the Air, Field Day, and more";

```suggestion
    description = "Simple, portable logger tailored for activities like Parks on the Air, Field Day, and more";
```
nit
