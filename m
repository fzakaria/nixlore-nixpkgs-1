From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.calligra: 3.2.1 -> 4.0.1
Date: Fri, 27 Sep 2024 19:01:30 +0000
Message-ID: <344930.rc1779035251@nixpkgs.nixlore.dev>
In-Reply-To: <344930.patch.faa4fdb825cd@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev> <344930.patch.faa4fdb825cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930#discussion_r1779035251
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/calligra/default.nix b/pkgs/kde/misc/calligra/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      zraexy
> +      sigmasquadron
> +    ];
> +    license = with lib.licenses; [
> +      gpl2
> +      lgpl2
> +    ];
> +    mainPackage = "calligralauncher";

I think you mean `mainProgram`
