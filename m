From: "xosnrdev" <xosnrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cargonode: init at 0.1.2
Date: Sat, 07 Dec 2024 12:31:40 +0000
Message-ID: <361643.rc1874409309@nixpkgs.nixlore.dev>
In-Reply-To: <361643.rc1874403264@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev> <361643.rc1874403264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643#discussion_r1874409309
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mainProgram = "cargonode";
> +    homepage = "https://github.com/xosnrdev/cargonode";
> +    changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    maintainers = with maintainers; [ xosnrdev ];

@Aleksanaa Done.

Thanks for the feedback.
