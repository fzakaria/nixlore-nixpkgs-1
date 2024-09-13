From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-facter: init at 0.1.0
Date: Fri, 13 Sep 2024 20:22:52 +0000
Message-ID: <341603.rc1759454628@nixpkgs.nixlore.dev>
In-Reply-To: <341603.patch.5a6db3bc9310@nixpkgs.nixlore.dev>
References: <341603@nixpkgs.nixlore.dev> <341603.patch.5a6db3bc9310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341603#discussion_r1759454628
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-facter/package.nix b/pkgs/by-name/ni/nixos-facter/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-X git.numtide.com/numtide/nixos-facter/build.Version=v${version}"
> +    "-X github.com/numtide/nixos-facter/pkg/build.System=${stdenv.hostPlatform.system}"
> +  ];
> +
> +  meta = {
> +    description = "declarative hardware configuration for NixOS";
> +    homepage = "https://github.com/numtide/nixos-facter";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
