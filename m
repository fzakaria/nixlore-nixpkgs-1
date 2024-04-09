From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bio-gappa: init at 0.8.4
Date: Tue, 09 Apr 2024 11:16:31 +0000
Message-ID: <295944.rc1557466941@nixpkgs.nixlore.dev>
In-Reply-To: <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
References: <295944@nixpkgs.nixlore.dev> <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295944#discussion_r1557466941
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      main focus are evolutionary placements of short environmental sequences
> +      on a reference phylogenetic tree. Such data are typically produced by
> +      tools such as EPA-ng, RAxML-EPA or pplacer, and usually stored in jplace
> +      files.
> +    '';
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ bzizou ];

```suggestion
    maintainers = with maintainers; [ bzizou ];
    mainProgram = "gappa";
```
