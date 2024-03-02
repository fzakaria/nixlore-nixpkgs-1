From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Sat, 02 Mar 2024 18:12:51 +0000
Message-ID: <270197.rc1510015161@nixpkgs.nixlore.dev>
In-Reply-To: <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1510015161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "A wayland-native, highly customizable runner";
> +    homepage = "https://github.com/kirottu/anyrun";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ eclairevoyant NotAShelf ];
> +    mainProgram = "anyrun";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```
that's the default for buildRustPackage and we should not repeat it
