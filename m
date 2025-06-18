From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 09:15:46 +0000
Message-ID: <417756.rc2154097478@nixpkgs.nixlore.dev>
In-Reply-To: <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154097478
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    install -Dm755 "${src}/img/ico/ico_64.png" "$out/share/icons/hicolor/64x64/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/img/ico/ico_128.png" "$out/share/icons/hicolor/128x128/apps/xyz.TOS.Nero.png"
> +    install -Dm755 "${src}/xyz.TOS.Nero.desktop" "$out/share/applications/xyz.TOS.Nero.desktop"
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/SeongGino/Nero-umu";
> +    description = "A fast and efficient Proton prefix runner and manager, using umu as its backend for Steam-like compatibility with non-Steam applications.";

```suggestion
    description = "Fast and efficient Proton prefix runner and manager using umu as backend";
```

Too long
