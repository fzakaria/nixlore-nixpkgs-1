From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Tue, 02 Jul 2024 17:11:30 +0000
Message-ID: <323744.rc1662894077@nixpkgs.nixlore.dev>
In-Reply-To: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev> <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#discussion_r1662894077
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Easy way to manage all your Geo resources. Available as both a CLI and a Go library";
> +    homepage = "https://github.com/MetaCubeX/geo";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
