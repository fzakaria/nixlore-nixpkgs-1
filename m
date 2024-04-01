From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] walker: init at 0.0.68
Date: Mon, 01 Apr 2024 15:20:48 +0000
Message-ID: <296165.rc1546440956@nixpkgs.nixlore.dev>
In-Reply-To: <296165.patch.b1d099549760@nixpkgs.nixlore.dev>
References: <296165@nixpkgs.nixlore.dev> <296165.patch.b1d099549760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296165#discussion_r1546440956
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  gtk4,
> +  gtk4-layer-shell,
> +  gobject-introspection,
> +  pkg-config,
> +}:
> +
> +buildGo122Module rec {

```suggestion
buildGoModule rec {
```

`buildGoModule == buildGo122Module` is in latest Nixpkgs.
