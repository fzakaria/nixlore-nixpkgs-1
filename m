From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfind: init at 0.4.0
Date: Fri, 07 Jun 2024 21:04:59 +0000
Message-ID: <317742.rc1631690711@nixpkgs.nixlore.dev>
In-Reply-To: <317742.patch.57597e7e5b5b@nixpkgs.nixlore.dev>
References: <317742@nixpkgs.nixlore.dev> <317742.patch.57597e7e5b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317742#discussion_r1631690711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zfind/package.nix b/pkgs/by-name/zf/zfind/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-mmoJrqWRmJTAR2wkAB52mpYEEj3XD+jHvlVrw51vqys=";
> +
> +  ldflags = [ "-X" "main.appVersion=${version}" ];
> +
> +  meta = with lib; {
> +    description = "zfind allows you to search for files, including inside tar, zip, 7z and rar archives. It makes finding files easy with a filter syntax that is similar to an SQL-WHERE clause.";

```suggestion
    description = "zfind allows you to search for files, including inside tar, zip, 7z and rar archives";
```

or move that into longDescription
