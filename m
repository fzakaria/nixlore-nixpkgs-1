From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest: init at 1.3.0
Date: Wed, 13 Nov 2024 02:35:20 +0000
Message-ID: <355387.rc1839294259@nixpkgs.nixlore.dev>
In-Reply-To: <355387.patch.7dd004fe3ccc@nixpkgs.nixlore.dev>
References: <355387@nixpkgs.nixlore.dev> <355387.patch.7dd004fe3ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355387#discussion_r1839294259
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedtest/package.nix b/pkgs/by-name/sp/speedtest/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  strictDeps = true;
> +
> +  build-system = [
> +    meson
> +    ninja
> +  ];
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    meson
    ninja
```

(`build-system` is used for python build-time dependencies)
