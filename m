From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Mon, 01 Jul 2024 12:24:50 +0000
Message-ID: <323744.rc1660971758@nixpkgs.nixlore.dev>
In-Reply-To: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev> <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#discussion_r1660971758
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Easy way to manage all your Geo resources. Available as both a CLI and a Go library";
> +    homepage = "https://github.com/MetaCubeX/geo";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ oluceps ];
> +    mainProgram = "geo";
> +  };

```suggestion
  meta = {
    description = "Easy way to manage all your Geo resources. Available as both a CLI and a Go library";
    homepage = "https://github.com/MetaCubeX/geo";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ oluceps ];
    mainProgram = "geo";
  };
```
