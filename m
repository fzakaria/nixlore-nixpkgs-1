From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Fri, 24 May 2024 08:35:00 +0000
Message-ID: <313761.rc1613092762@nixpkgs.nixlore.dev>
In-Reply-To: <313761.patch.cf27cbd0de4c@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.patch.cf27cbd0de4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1613092762
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rm -rf README.md LICENSE icons extra
> +    cp -r themes/* $out/share/themes/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Everforest theme for GTK based desktop environments";
> +    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/blob/8481714cf9ed5148694f1916ceba8fe21e14937b/themes/Everforest-Dark-B/metacity-1/metacity-theme-3.xml#L6
