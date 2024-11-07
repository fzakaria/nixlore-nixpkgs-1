From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamctl: init at 0.9.5
Date: Thu, 07 Nov 2024 13:34:45 +0000
Message-ID: <347186.rc1832691601@nixpkgs.nixlore.dev>
In-Reply-To: <347186.patch.7f1ff0aa68ae@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev> <347186.patch.7f1ff0aa68ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186#discussion_r1832691601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    arrow
> +    beautifulsoup4
> +    pyqrcode
> +    steam
> +    tqdm
> +    vpk
> +  ];
> +

Could you enable `pythonImportsCheck` for a smoke test?
