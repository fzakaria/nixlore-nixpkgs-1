From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Thu, 29 Aug 2024 20:39:48 +0000
Message-ID: <336646.rc1737151797@nixpkgs.nixlore.dev>
In-Reply-To: <336646.rc1734978637@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.rc1734978637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1737151797
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffts/package.nix b/pkgs/by-name/ff/ffts/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-Wno-deprecated"
> +  ];
> +
> +  meta = with lib; {
> +    description = "The Fastest Fourier Transform in the South";
> +    homepage = "http://anthonix.com/ffts";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [

This came from the original MR, https://github.com/NixOS/nixpkgs/pull/29816. I'll let @hansfbaier and @thoughtpolice confirm.

I will add myself as well.
