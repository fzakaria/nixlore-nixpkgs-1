From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwsteamgtk: init at 0.6.9
Date: Wed, 14 Feb 2024 02:15:19 +0000
Message-ID: <280103.rc1488806692@nixpkgs.nixlore.dev>
In-Reply-To: <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
References: <280103@nixpkgs.nixlore.dev> <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280103#discussion_r1488806692
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    python3Packages.packaging
> +    python3Packages.pygobject3
> +  ];
> +
> +  meta = {
> +    description = "A simple Gtk wrapper for Adwaita-for-Steam";
> +    homepage = "https://github.com/Foldex/AdwSteamGtk";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

Should be okay to use gpl3Plus, as https://github.com/Foldex/AdwSteamGtk/blob/b73387001004f91ebd3bc479034370ef22a8a979/data/io.github.Foldex.AdwSteamGtk.appdata.xml.in#L4
