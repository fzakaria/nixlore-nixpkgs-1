From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja: init at 4.0.0
Date: Wed, 26 Jun 2024 21:09:51 +0000
Message-ID: <322496.rc1655528441@nixpkgs.nixlore.dev>
In-Reply-To: <322496.rc1655520776@nixpkgs.nixlore.dev>
References: <322496@nixpkgs.nixlore.dev> <322496.rc1655520776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322496#discussion_r1655528441
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-ninja/package.nix b/pkgs/by-name/bi/binary-ninja/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    license = {
> +      fullName = "Binaryninja Non-Commercial License Agreement";
> +      url = "https://docs.binary.ninja/about/license.html";
> +      free = false;
> +    };
> +    mainProgram = "binaryninja";
> +    maintainers = with maintainers; [ rookeur ];
> +    platforms = intersectLists platforms.linux platforms.x86;

exactly thank you !
