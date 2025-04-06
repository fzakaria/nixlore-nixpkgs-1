From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 21:24:23 +0000
Message-ID: <396271.rc2030275484@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030240457@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030275484
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    openssl
> +    icu
> +    mysql80 # Provides libmysqlclient.so for the bundled Qt SQL plugin
> +
> +    libdrm
> +  ];
> +
> +  preFixup = ''

Yes, but to make the file more linear anyways for clarity it could be said that putting preFixup lower in the file is more readable. Order doesn't matter in an attrset, but you wouldn't put pname last, no? Just a nit tho.
