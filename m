From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: init at 2.0.1
Date: Sun, 21 Jan 2024 10:08:19 +0000
Message-ID: <282067.rc1460789633@nixpkgs.nixlore.dev>
In-Reply-To: <282067.rc1459865328@nixpkgs.nixlore.dev>
References: <282067@nixpkgs.nixlore.dev> <282067.rc1459865328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282067#discussion_r1460789633
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${finalAttrs.version}";
> +    description = "Convert and manipulate images";
> +    homepage = "https://gitlab.com/adhami3310/Switcheroo";
> +    license = licenses.gpl3Plus;

I think that license text covers both cases (see section 1.4) and the code must specify which case it is. The [about window](https://gitlab.com/adhami3310/Switcheroo/-/blob/v2.0.1/src/widgets/about_window.rs?ref_type=tags#L29) shows [GPL 3 or later](https://gtk-rs.org/gtk4-rs/stable/latest/docs/gtk4/enum.License.html#variant.Gpl30). Do you agree with `gpl3Plus`?
