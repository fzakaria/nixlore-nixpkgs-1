From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Fri, 10 Jan 2025 10:18:06 +0000
Message-ID: <372614.rc1910151634@nixpkgs.nixlore.dev>
In-Reply-To: <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev> <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#discussion_r1910151634
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      Cura converts 3D models into paths for a 3D printer. It prepares your print for maximum accuracy, minimum printing time and good reliability with many extra features that make your print come out great.
> +    '';
> +    license = lib.licenses.lgpl3;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      pbek
> +      nh2
> +      FliegendeWurst

```suggestion
      fliegendewurst
```
