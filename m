From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 00:06:16 +0000
Message-ID: <300051.rc1544966845@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1544966845
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/filepicker.nix b/pkgs/by-name/vd/vdhcoapp/filepicker.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "File picker used by VDHCoApp";
> +    homepage = "https://github.com/paulrouget/static-filepicker";
> +    license = licenses.gpl2;
> +    mainProgram = "filepicker";
> +    maintainers = with maintainers; [ hannesgith ]; # paulrouget is the original author but not in nixos maintainers list

```suggestion
    maintainers = with maintainers; [ hannesgith ];
```

comment is unnecessary, the author and maintainer of a package are usually different people.
the author handles the upstream code, and the maintainer handles writing a nix derivation that compiles that code.
