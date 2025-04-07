From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 20:26:22 +0000
Message-ID: <396769.rc2031959667@nixpkgs.nixlore.dev>
In-Reply-To: <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2031959667
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "Convert glTF extras to Bevy Components using reflection";
> +    homepage = "https://github.com/rust-adventure/skein";
> +    license = with licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with maintainers; [ guelakais ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Convert glTF extras to Bevy Components using reflection";
    homepage = "https://github.com/rust-adventure/skein";
    license = with lib.licenses; [
      mit
      asl20
    ];
    maintainers = [ lib.maintainers.guelakais ];
    platforms = lib.platforms.all;
```
