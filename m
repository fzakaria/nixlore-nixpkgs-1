From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Tue, 21 Nov 2023 17:35:52 +0000
Message-ID: <268980.rc1400944577@nixpkgs.nixlore.dev>
In-Reply-To: <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1400944577
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gtk4
> +    libadwaita
> +    pango
> +  ];
> +
> +  meta = with lib; {
> +    description = "Satty - Modern Screenshot Annotation. A Screenshot Annotation Tool inspired by Swappy and Flameshot";
> +    homepage = "https://github.com/gabm/Satty/tree/main";

```suggestion
    homepage = "https://github.com/gabm/Satty";
```
