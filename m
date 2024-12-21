From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivyterm: 0-unstable-2024-10-23 > 1.0.0
Date: Sat, 21 Dec 2024 16:28:43 +0000
Message-ID: <366885.rc1894654109@nixpkgs.nixlore.dev>
In-Reply-To: <366885.rc1894592968@nixpkgs.nixlore.dev>
References: <366885@nixpkgs.nixlore.dev> <366885.rc1894592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366885#discussion_r1894654109
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
> @@ -4,46 +4,45 @@
> [...]
>    ];
>  
> +  postInstall = ''
> +    install -D data/com.tomiyou.ivyTerm.desktop -t $out/share/applications
> +    install -D data/com.tomiyou.ivyTerm.svg -t $out/share/icons
> +  '';
> +
>    meta = {

Done
