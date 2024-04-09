From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfarer: init at 1.2.4
Date: Tue, 09 Apr 2024 07:25:33 +0000
Message-ID: <302772.rc1557096578@nixpkgs.nixlore.dev>
In-Reply-To: <302772.patch.2f318100a667@nixpkgs.nixlore.dev>
References: <302772@nixpkgs.nixlore.dev> <302772.patch.2f318100a667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302772#discussion_r1557096578
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfarer/package.nix b/pkgs/by-name/wa/wayfarer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gtk4
> +    libpulseaudio
> +  ];
> +
> +  meta = with lib; {
> +    description = "Screen recorder for GNOME / Wayland / pipewire";
> +    homepage = "https://github.com/stronnag/wayfarer";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

See https://github.com/stronnag/wayfarer?tab=readme-ov-file#miscellaneous
