From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Sun, 24 Mar 2024 00:09:54 +0000
Message-ID: <290113.rc1536711523@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1536698157@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1536698157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1536711523
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    })
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  configureFlags = [
> +    "--with-libssl=yes"
> +    "--disable-gui"

i have updated it and removed postbuild
