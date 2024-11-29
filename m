From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilp: init at 1.18
Date: Fri, 29 Nov 2024 13:27:12 +0000
Message-ID: <359950.rc1863526593@nixpkgs.nixlore.dev>
In-Reply-To: <359950.patch.1508c6ea4555@nixpkgs.nixlore.dev>
References: <359950@nixpkgs.nixlore.dev> <359950.patch.1508c6ea4555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359950#discussion_r1863526593
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilp/package.nix b/pkgs/by-name/ti/tilp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    libticonv
> +    libtifiles2
> +    libticables2
> +    libticalcs2
> +    gtk2
> +  ];
> +  meta = {
> +    description = "TILP is a program allowing a computer to communicate with TI graphing calculators";

```suggestion
    description = "Communicate with TI graphing calculators";
```
