From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugm: init at 1.4.0
Date: Fri, 09 Feb 2024 11:43:10 +0000
Message-ID: <287467.rc1484208579@nixpkgs.nixlore.dev>
In-Reply-To: <287467.patch.8794795cb905@nixpkgs.nixlore.dev>
References: <287467@nixpkgs.nixlore.dev> <287467.patch.8794795cb905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287467#discussion_r1484208579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-Co8JN0WEc1I08My9m7iyAshtEO4aszN8/sCvoGFJv2A=";
> +  };
> +
> +  vendorHash = "sha256-34D9fQnmKnOyUqshduLmFiVgcVKi7mDKBs3X5ZQxsuw=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Fix unaligned table when running this program under a CJK environment

Is this nessarily needed for all users?
