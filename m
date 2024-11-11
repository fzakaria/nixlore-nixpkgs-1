From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: init at 0.0.7
Date: Mon, 11 Nov 2024 11:01:45 +0000
Message-ID: <353527.rc1836495069@nixpkgs.nixlore.dev>
In-Reply-To: <353527.patch.4c70d33f9785@nixpkgs.nixlore.dev>
References: <353527@nixpkgs.nixlore.dev> <353527.patch.4c70d33f9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353527#discussion_r1836495069
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A language server that handles hover information in package.json files";

```suggestion
    description = "Language server that handles hover information in package.json files";
```
