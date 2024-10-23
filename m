From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Add gitlab-rails and gitlab-rake to packages
Date: Wed, 23 Oct 2024 12:13:56 +0000
Message-ID: <350433.rc1812612067@nixpkgs.nixlore.dev>
In-Reply-To: <350433.patch.f12dbbf5310d@nixpkgs.nixlore.dev>
References: <350433@nixpkgs.nixlore.dev> <350433.patch.f12dbbf5310d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350433#discussion_r1812612067
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -279,6 +279,18 @@ in {
> [...]
> +        default = gitlab-rails;
> +        description = "The gitlab-rails package to use.";
> +      };
> +
> +      packages.gitlab-rake = mkOption {
> +        type = types.package;
> +        default = gitlab-rake;
> +        description = "The gitlab-rake package to use.";

```suggestion
        default = gitlab-rake;
        defaultText = "";
        description = "The gitlab-rake package to use.";
```
