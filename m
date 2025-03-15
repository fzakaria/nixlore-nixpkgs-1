From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Sat, 15 Mar 2025 03:16:30 +0000
Message-ID: <389933.rc1996541595@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc1996488023@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc1996488023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r1996541595
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  buildPhase = ''
> +    ninja -C build
> +  '';
> +
> +  installPhase = ''
> +    ninja -C build install
> +  '';

Hello 👋
Yes, i initially indeed didnt keep it assuming it wouldnt be needed 
however for some reason i needed to explicitely state this for the package to successfully build,
So i would suggest to keep it unless have some other solution
