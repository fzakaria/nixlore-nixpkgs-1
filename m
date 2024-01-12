From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Fri, 12 Jan 2024 18:27:14 +0000
Message-ID: <278549.rc1450793840@nixpkgs.nixlore.dev>
In-Reply-To: <278549.rc1450789427@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.rc1450789427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1450793840
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldfags = [ "-s" "-w" ];
> +
> +  checkFlags = [
> +    # Test tries to find files using git
> +    "-skip=^TestGoldens"
> +  ];
> +
> +  meta = {

Not sure about this one, they don't do GitHub releases, so this will just point to the bare tag and won't be that helpful: https://github.com/google/keep-sorted/releases/tag/v0.2.0
But I can add it anyway if you like.
