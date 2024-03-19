From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] job-security: init at unstable-0-2024-03-24
Date: Tue, 19 Mar 2024 10:24:21 +0000
Message-ID: <294017.rc1530092814@nixpkgs.nixlore.dev>
In-Reply-To: <294017.rc1527629765@nixpkgs.nixlore.dev>
References: <294017@nixpkgs.nixlore.dev> <294017.rc1527629765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294017#discussion_r1530092814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/job-security/package.nix b/pkgs/by-name/jo/job-security/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "job-security";
> +    rev = "50163cb4259b86aa3c9bd4eaccef83d73a0747db";
> +    hash = "sha256-OXLL6jMCc+1XkOZjK/FQY1hBthi1CkWt/CX8uqf3C/E=";
> +  };
> +
> +  cargoHash = "sha256-s/oL2NYZXPVQSzdH3p815156kYmLJ294edh7vBzRNT4=";
> +
> +  # unresolved import `ptyprocess`

Oh, there is a rust crate also named like that. That's indeed an upstream error.
