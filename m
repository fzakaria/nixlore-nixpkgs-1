From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 07:38:22 +0000
Message-ID: <350078.rc1820273056@nixpkgs.nixlore.dev>
In-Reply-To: <350078.patch.8eb50527fcff@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev> <350078.patch.8eb50527fcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1820273056
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvt/package.nix b/pkgs/by-name/mv/mvt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Tool to facilitate the consensual forensic analysis of Android and iOS devices";
> +    homepage = "https://docs.mvt.re/en/latest/";
> +    license = lib.licenses.mvt;
> +    changelog = "https://github.com/mvt-project/mvt/releases/tag/v${version}";
> +    maintainers = with lib.maintainers; [ PapayaJackal ];

missing `mainProgram`
