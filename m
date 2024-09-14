From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-facter: init at 0.1.0
Date: Sat, 14 Sep 2024 15:27:38 +0000
Message-ID: <341603.rc1759753023@nixpkgs.nixlore.dev>
In-Reply-To: <341603.patch.5a6db3bc9310@nixpkgs.nixlore.dev>
References: <341603@nixpkgs.nixlore.dev> <341603.patch.5a6db3bc9310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341603#discussion_r1759753023
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-facter/package.nix b/pkgs/by-name/ni/nixos-facter/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Declarative hardware configuration for NixOS";
> +    homepage = "https://github.com/numtide/nixos-facter";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.brianmcgee ];
> +    mainProgram = "nixos-facter";

```suggestion
    mainProgram = "nixos-facter";
    platforms = lib.platforms.linux;
```

hwinfo is only on Linux, and I don't think you need this on other systems for now?
