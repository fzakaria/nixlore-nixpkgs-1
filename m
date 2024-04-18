From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Thu, 18 Apr 2024 14:54:25 +0000
Message-ID: <304029.rc1570923480@nixpkgs.nixlore.dev>
In-Reply-To: <304029.r2009133755@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev> <304029.r2009133755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#discussion_r1570923480
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sandbar/default.nix b/pkgs/applications/misc/sandbar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  buildInputs = [ wayland pixman fcft ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kolunmi/sandbar";
> +    description = "dwm-like bar for the river wayland compositor";

```suggestion
    description = "DWM-like bar for the river wayland compositor";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
