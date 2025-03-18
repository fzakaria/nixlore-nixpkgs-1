From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babl: 0.1.110 -> 0.1.112
Date: Tue, 18 Mar 2025 07:13:03 +0000
Message-ID: <390718.rc2000352983@nixpkgs.nixlore.dev>
In-Reply-To: <390718.rc1999334390@nixpkgs.nixlore.dev>
References: <390718@nixpkgs.nixlore.dev> <390718.rc1999334390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390718#discussion_r2000352983
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
> @@ -1,53 +1,63 @@
> [...]
>      vala
> +    w3m
>    ];
>  
> -  buildInputs = [
> -    lcms2
> -  ];
> +  buildInputs = [ lcms2 ];

yeah... nixfmt does that
