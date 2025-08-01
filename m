From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Fri, 01 Aug 2025 04:51:17 +0000
Message-ID: <422160.rc2246890094@nixpkgs.nixlore.dev>
In-Reply-To: <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r2246890094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    gradle
> +    dart-sass
> +    libarchive
> +    makeWrapper
> +  ];
> +  buildInputs = [
> +    jre
> +  ];

```suggestion
  buildInputs = [ jre ];
```
