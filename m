From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 21:32:43 +0000
Message-ID: <396271.rc2030277362@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030240457@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030277362
X-GitHub-Login: scriptod911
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

I will be happy to do it for better readability. I will make this change.
