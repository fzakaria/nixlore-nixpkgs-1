From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Thu, 22 Aug 2024 09:40:36 +0000
Message-ID: <328849.rc1726718852@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.5a930f96869a@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.5a930f96869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1726718852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafill/package.nix b/pkgs/by-name/al/alphafill/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PDB-REDO";
> +    repo = "alphafill";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-vXzylvecsYDxmQ2r9W8aQsMYZqzY1mIIQLJHUCDWi9k=";
> +  };
> +
> +  prePatch = ''

Same here
