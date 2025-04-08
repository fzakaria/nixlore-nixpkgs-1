From: "j-pap" <j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Tue, 08 Apr 2025 19:34:35 +0000
Message-ID: <396483.rc2033903531@nixpkgs.nixlore.dev>
In-Reply-To: <396483.rc2032357817@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.rc2032357817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2033903531
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  sourceRoot = "source/framework";
> +  nativeBuildInputs = [
> +    imagemagick
> +  ];
> +
> +  buildPhase = ''

Wow, thank you for that detailed explaination! I knew install had runHooks, but didn't know those other phases did. I'll be sure to update code, thanks again!
