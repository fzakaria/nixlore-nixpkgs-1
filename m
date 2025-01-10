From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Fri, 10 Jan 2025 10:18:37 +0000
Message-ID: <372614.rc1910152280@nixpkgs.nixlore.dev>
In-Reply-To: <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev> <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#discussion_r1910152280
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  meta = {
> +    description = "3D printing software";
> +    homepage = "https://github.com/ultimaker/cura";
> +    longDescription = ''
> +      Cura converts 3D models into paths for a 3D printer. It prepares your print for maximum accuracy, minimum printing time and good reliability with many extra features that make your print come out great.
> +    '';
> +    license = lib.licenses.lgpl3;

```suggestion
    license = lib.licenses.lgpl3Plus;
```
