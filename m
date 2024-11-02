From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyi: init at 1.0.4
Date: Sat, 02 Nov 2024 15:54:00 +0000
Message-ID: <332964.rc1826592398@nixpkgs.nixlore.dev>
In-Reply-To: <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev> <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964#discussion_r1826592398
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "dnkl";
> +    repo = "fyi";
> +    rev = finalAttrs.version;
> +    hash = "sha256-UGkShHziREQTkQUlbFXT1144BiBApFVbCvu5A1DuoMI=";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];

Is `depsBuildBuild` necessary here? Does cross fail without it?
