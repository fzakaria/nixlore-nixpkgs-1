From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp4fpsmod: init at 0.27
Date: Sat, 02 Nov 2024 14:53:09 +0000
Message-ID: <333636.rc1826582908@nixpkgs.nixlore.dev>
In-Reply-To: <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev> <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636#discussion_r1826582908
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    longDescription = ''
> +      Tiny mp4 time code editor. You can use this for changing fps,
> +      delaying audio tracks, executing DTS compression, extracting
> +      time codes of mp4.
> +    '';
> +    homepage = "https://github.com/nu774/mp4fpsmod";
> +    license = with lib.licenses; [
> +      # All files are distributed as Public Domain, except for the followings:

```suggestion
      # All files are distributed as Public Domain, except for the followings:
      publicDomain
```
