From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Sun, 16 Jun 2024 17:35:28 +0000
Message-ID: <315825.rc1641928091@nixpkgs.nixlore.dev>
In-Reply-To: <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1641928091
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp $src/icon.png $out/share/icons/hicolor/256x256/apps/
> +  '';
> +
> +  meta = {
> +    description = "A fast and simple GPU-accelerated image manipulation program";

```suggestion
    description = "Fast and simple GPU-accelerated image manipulation program";
```

https://github.com/NixOS/nixpkgs/pull/317959

Well yeah I don't like it but yeah
