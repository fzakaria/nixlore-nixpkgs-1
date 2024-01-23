From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: init at 1.0.0
Date: Tue, 23 Jan 2024 12:15:40 +0000
Message-ID: <276931.rc1463185764@nixpkgs.nixlore.dev>
In-Reply-To: <276931.patch.85fe7c5226ca@nixpkgs.nixlore.dev>
References: <276931@nixpkgs.nixlore.dev> <276931.patch.85fe7c5226ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276931#discussion_r1463185764
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  CASROOT = opencascade-occt;
> +
> +  meta = with lib; {
> +    description = "3D CAD application";
> +    homepage = "https://dune3d.org";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

cf. https://github.com/dune3d/dune3d/blob/58613f1305931523b58b60d94f25668ef5392d1d/org.dune3d.dune3d.metainfo.xml#L6
