From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bauh: init at 0.10.7
Date: Wed, 03 Apr 2024 20:01:38 +0000
Message-ID: <301331.rc1550381226@nixpkgs.nixlore.dev>
In-Reply-To: <301331.patch.dbfc3602f503@nixpkgs.nixlore.dev>
References: <301331@nixpkgs.nixlore.dev> <301331.patch.dbfc3602f503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301331#discussion_r1550381226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bauh/package.nix b/pkgs/by-name/ba/bauh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    dateutil
> +    pyaml
> +    pyqt5
> +    requests
> +  ];
> +
> +  meta = with lib; {
> +    desscription = "GUI for managing your Linux applications. Supports AppImage, Debian and Arch packages (including AUR), Flatpak, Snap and native Web applications";

```suggestion
    description = "GUI for managing your Linux applications. Supports AppImage, Debian, Arch, Flatpak, Snap and Web apps";
```

Don't make it too long
