From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 09 Mar 2024 07:10:58 +0000
Message-ID: <294436.rc1518501188@nixpkgs.nixlore.dev>
In-Reply-To: <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1518501188
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/EliverLara/Andromeda-gtk";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ jakedevs ];
```

New packages must have at least one maintainer. This can be you or another community member.
