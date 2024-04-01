From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-monitor-config: init at unstable-2023-09-26
Date: Mon, 01 Apr 2024 14:56:44 +0000
Message-ID: <290444.rc1546415137@nixpkgs.nixlore.dev>
In-Reply-To: <290444.patch.054bec14dbee@nixpkgs.nixlore.dev>
References: <290444@nixpkgs.nixlore.dev> <290444.patch.054bec14dbee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290444#discussion_r1546415137
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-monitor-config/package.nix b/pkgs/by-name/gn/gnome-monitor-config/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  buildInputs = [ cairo ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/gnome-monitor-config $out/bin/
> +  '';

```suggestion
    runHook postInstall
  '';
```
