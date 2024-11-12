From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yuki-iptv: init at 0.0.15
Date: Tue, 12 Nov 2024 16:50:07 +0000
Message-ID: <351691.rc1838448600@nixpkgs.nixlore.dev>
In-Reply-To: <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev> <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691#discussion_r1838448600
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "IPTV player with EPG support";
> +    license = lib.licenses.cc-by-40;
> +    platforms = lib.platforms.linux;
> +    homepage = "https://codeberg.org/liya/yuki-iptv";

```suggestion
    homepage = "https://codeberg.org/liya/yuki-iptv";
    maintainers = [ lib.maintainers.anthr76 ];
```
New packages must have a maintainer.
You also need to add yourself to `maintainer-list.nix`
