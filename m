From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-rfc-style: init at unstable-2024-01-15
Date: Tue, 16 Jan 2024 21:01:45 +0000
Message-ID: <276503.rc1454031555@nixpkgs.nixlore.dev>
In-Reply-To: <276503.patch.22cd1fb65ffe@nixpkgs.nixlore.dev>
References: <276503@nixpkgs.nixlore.dev> <276503.patch.22cd1fb65ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276503#discussion_r1454031555
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +  jailbreak = true;
> +  homepage = "https://github.com/serokell/nixfmt";
> +  description = "An opinionated formatter for Nix";
> +  license = lib.licenses.mpl20;
> +  mainProgram = "nixfmt";
> +  maintainers = [
> +    lib.maintainers._0x4A6F lib.maintainers.infinisil

Maybe I'd be wise to add a team to teams-list.nix? That way it's both more visible who is in the team (and it can even be pinged as part of the release efforts :heart:) and if we get more packages, we can update the maintainer list with team members in one location
