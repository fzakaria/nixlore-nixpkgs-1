From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Tue, 25 Nov 2025 10:00:06 +0000
Message-ID: <415884.rc2559356368@nixpkgs.nixlore.dev>
In-Reply-To: <415884.patch.9a5911842896@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev> <415884.patch.9a5911842896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#discussion_r2559356368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    inherit (libglycin) glycinPathsPatch;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "FlatHub-first app store for GNOME";
> +    homepage = "https://github.com/kolunmi/bazaar";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/search?q=repo%3Akolunmi%2Fbazaar%20gpl&type=code
