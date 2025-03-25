From: "imsuck" <imsuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Tue, 25 Mar 2025 15:35:06 +0000
Message-ID: <393066.rc2012387704@nixpkgs.nixlore.dev>
In-Reply-To: <393066.rc2012099180@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.rc2012099180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2012387704
X-GitHub-Login: imsuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "jbensmann";
> +    repo = "mouseless";
> +    rev = "v${version}";
> +    hash = "sha256-iDSTV2ugvHoBuQWmMg2ILXP/Mlt7eq5B2dVaB0jwJOE=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A replacement for the mouse in Linux";

This I just copied from the repo's About section. I think I'll keep it like that. 😅
