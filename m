From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialgram: init at 5.4.1.1
Date: Thu, 04 Jul 2024 18:16:34 +0000
Message-ID: <321531.rc1665986142@nixpkgs.nixlore.dev>
In-Reply-To: <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
References: <321531@nixpkgs.nixlore.dev> <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321531#discussion_r1665986142
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      owner = "kukuruzka165";
> +      repo = "materialgram";
> +      rev = "v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-OlXcDsjZ59/GjysfFAOo6dAoNnUY5hBD9NuNgTR4rXc=";
> +    };
> +
> +    postFixup =

We shall not duplicate this part in every tdesktop fork.... Lemme do a quick preparatory PR to clean things up.
