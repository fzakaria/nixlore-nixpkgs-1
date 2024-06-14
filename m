From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxcs: init at 1.1.0
Date: Fri, 14 Jun 2024 14:46:30 +0000
Message-ID: <318453.rc1639943162@nixpkgs.nixlore.dev>
In-Reply-To: <318453.patch.305f2d8dd46f@nixpkgs.nixlore.dev>
References: <318453@nixpkgs.nixlore.dev> <318453.patch.305f2d8dd46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318453#discussion_r1639943162
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "NRK";
> +    repo = "sxcs";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-rYmbbdZjeLCvGvNocI3+KVU2KBkYvRisayTyScTRay8=";
> +  };
> +

Needing `installShellFiles` as `nativeBuildInputs`
