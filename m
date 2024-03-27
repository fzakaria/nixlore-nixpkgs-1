From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkhash: init at 1.5
Date: Wed, 27 Mar 2024 04:12:43 +0000
Message-ID: <298192.rc1540434531@nixpkgs.nixlore.dev>
In-Reply-To: <298192.patch.6929a7444d4f@nixpkgs.nixlore.dev>
References: <298192@nixpkgs.nixlore.dev> <298192.patch.6929a7444d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298192#discussion_r1540434531
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkhash/package.nix b/pkgs/by-name/gt/gtkhash/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libb2
> +    libgcrypt
> +  ];
> +
> +  strictDeps = true;
> +  meta = with lib; {
> +    description = "A cross-platform desktop utility for computing message digests or checksums";
> +    homepage = "https://github.com/gtkhash/gtkhash";

```suggestion
    homepage = "https://gtkhash.org";
```
