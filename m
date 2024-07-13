From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sat, 13 Jul 2024 01:42:59 +0000
Message-ID: <326692.rc1676659079@nixpkgs.nixlore.dev>
In-Reply-To: <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1676659079
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --replace-fail 'opt/Archipelago/ArchipelagoLauncher' "archipelago"
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Archipelago Multi-Game Randomizer and Server";

```suggestion
    description = "Multi-Game Randomizer and Server";
```
