From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Mon, 03 Mar 2025 14:38:13 +0000
Message-ID: <386708.rc1977629015@nixpkgs.nixlore.dev>
In-Reply-To: <386708.r2654318462@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev> <386708.r2654318462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#discussion_r1977629015
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/Trakkr/package.nix b/pkgs/by-name/tr/Trakkr/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A mission tracking tool for Elite: Dangerous";
> +    longDescription = "Trakkr is specifically designed to assist Elite Dangerous missions, offering tailored support to enhance the efficiency and management of their operations.";
> +    homepage = "https://github.com/skybreakdigital/trakkr-app";
> +    mainProgram = "Trakkr";

binary is a capital?
