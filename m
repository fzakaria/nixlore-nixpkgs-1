From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivyterm: init at 0-unstable-2024-10-23
Date: Tue, 29 Oct 2024 04:55:08 +0000
Message-ID: <350745.rc1820086807@nixpkgs.nixlore.dev>
In-Reply-To: <350745.rc1819776865@nixpkgs.nixlore.dev>
References: <350745@nixpkgs.nixlore.dev> <350745.rc1819776865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350745#discussion_r1820086807
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtk4
> +    libadwaita
> +    pango
> +    vte-gtk4
> +  ];
> +
> +  doInstallCheck = true;
> +

Done
