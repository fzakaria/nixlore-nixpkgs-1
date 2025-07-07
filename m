From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lswmi: init at v1.2.0
Date: Mon, 07 Jul 2025 03:57:47 +0000
Message-ID: <423087.rc2188915486@nixpkgs.nixlore.dev>
In-Reply-To: <423087.rc2188912004@nixpkgs.nixlore.dev>
References: <423087@nixpkgs.nixlore.dev> <423087.rc2188912004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423087#discussion_r2188915486
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "lswmi"
> +  ];
> +
> +  meta = {
> +    description = "Utility to retrieve information about WMI devices on Linux";
> +    homepage = "https://github.com/Wer-Wolf/lswmi";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ ];

thanks, added myself: 30ec49c93f65a28746f2dcba20ee6e9f96bc39b0
