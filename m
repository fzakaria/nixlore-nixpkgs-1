From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 24 Sep 2024 14:51:46 +0000
Message-ID: <344225.rc1773529100@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1773529100
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The universal database tool";
> +    homepage = "https://www.dbvis.com/";
> +    maintainers = with lib.maintainers; [ boldikoller ];
> +    license = lib.licenses.unfree;
> +  };

```suggestion
    mainProgram = "dbvis";
  };
```

Would you add `mainProgram` ?
